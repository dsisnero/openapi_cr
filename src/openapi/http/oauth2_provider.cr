require "http/client"
require "http/server"
require "json"

module OpenApi
  module Http
    struct OAuth2Token
      property access_token : String
      property token_type : String?
      property expires_in : Int32?
      property refresh_token : String?
      property scope : String?
      property saved_at : Time

      def initialize(
        @access_token : String,
        @token_type : String? = nil,
        @expires_in : Int32? = nil,
        @refresh_token : String? = nil,
        @scope : String? = nil,
        @saved_at : Time = Time.utc,
      )
      end

      def expired? : Bool
        return false unless exp = @expires_in
        Time.utc >= @saved_at + exp.seconds
      end

      def to_json(json : JSON::Builder)
        json.start_document
        json.start_object
        json.field("access_token", @access_token)
        json.field("token_type", @token_type) if @token_type
        json.field("expires_in", @expires_in) if @expires_in
        json.field("refresh_token", @refresh_token) if @refresh_token
        json.field("scope", @scope) if @scope
        json.field("saved_at", @saved_at.to_rfc3339)
        json.end_object
        json.end_document
      end

      def self.from_json(string : String) : OAuth2Token
        data = JSON.parse(string)
        OAuth2Token.new(
          access_token: data["access_token"].as_s,
          token_type: data["token_type"]?.try(&.as_s),
          expires_in: data["expires_in"]?.try(&.as_i),
          refresh_token: data["refresh_token"]?.try(&.as_s),
          scope: data["scope"]?.try(&.as_s),
          saved_at: data["saved_at"]?.try { |value| Time.parse_rfc3339(value.as_s) } || Time.utc
        )
      end
    end

    module OAuth2TokenStore
      abstract def save(token : OAuth2Token) : Nil
      abstract def load : OAuth2Token?
      abstract def delete : Bool
    end

    class TokenStore
      include OAuth2TokenStore

      def initialize(@path : String)
      end

      def save(token : OAuth2Token) : Nil
        io = IO::Memory.new
        json = JSON::Builder.new(io)
        token.to_json(json)
        File.write(@path, io.to_s)
      end

      def load : OAuth2Token?
        return nil unless File.exists?(@path)
        OAuth2Token.from_json(File.read(@path))
      rescue
        nil
      end

      def delete : Bool
        return false unless File.exists?(@path)
        File.delete(@path)
        true
      rescue
        false
      end
    end

    # State machine for OAuth2 token lifecycle.
    # Port of kiota's DeviceCodeAuthenticationProvider + TempFolderCachingAccessTokenProvider
    # combined into a single state-based provider.
    #
    # States:
    #   Unauthenticated — no valid token → full auth (device_code or client_credentials)
    #   Authenticated   — valid token cached → return immediately
    #   Expired         — token expired, refresh_token available → try refresh
    #   Error           — refresh/network failure → clear cache, retry
    enum AuthState
      Unauthenticated
      Authenticated
      Expired
      Error
    end

    class OAuth2AccessTokenProvider
      include AccessTokenProvider

      getter client_id : String
      getter allowed_hosts_validator : AllowedHostsValidator?

      @token_url : String
      @client_secret : String
      @scope : String?
      @device_authorization_url : String?
      @device_code : String?
      @user_code : String?

      @state : AuthState = AuthState::Unauthenticated
      @access_token : String?
      @refresh_token : String?
      @expires_at : Time?
      @token_store : OAuth2TokenStore?
      @authorization_url : String?
      @redirect_port : Int32 = 0
      @callback_server : HTTP::Server?
      @auth_code : Channel(String)?

      def initialize(
        *,
        @token_url : String,
        @client_id : String,
        @client_secret : String,
        @scope : String? = nil,
        allowed_hosts : Array(String)? = nil,
        @token_store : OAuth2TokenStore? = nil,
        @device_authorization_url : String? = nil,
        @authorization_url : String? = nil,
        @redirect_port : Int32 = 0,
      )
        if hosts = allowed_hosts
          @allowed_hosts_validator = AllowedHostsValidator.new(hosts)
        end
        initialize_state_from_cache
      end

      def redirect_port : Int32
        @redirect_port
      end

      def close
        @callback_server.try(&.close)
      end

      def get_authorization_token(uri : URI, additional_auth_context : Hash(String, String)?) : String?
        # Proactive expiry check: if Authenticated but token died, transition
        if @state.authenticated? && token_expired?
          @state = @refresh_token ? AuthState::Expired : AuthState::Unauthenticated
        end

        case @state
        when AuthState::Unauthenticated
          handle_unauthenticated
        when AuthState::Authenticated
          @access_token
        when AuthState::Expired
          handle_expired
        when AuthState::Error
          handle_error
        end
      end

      # --- State handlers ---

      private def handle_unauthenticated : String?
        if @device_authorization_url
          fetch_device_code_token
        elsif @authorization_url
          fetch_authorization_code_token
        elsif response = request_token
          return nil unless response.success?
          parse_token_response(response.body)
        end

        if @access_token
          @state = AuthState::Authenticated
          persist_to_store
        end
        @access_token
      end

      private def handle_expired : String?
        if @refresh_token
          response = request_refresh_token
          if response && response.success?
            parse_token_response(response.body)
            if @access_token
              @state = AuthState::Authenticated
              persist_to_store
              return @access_token
            end
          end
        end
        @state = AuthState::Unauthenticated
        handle_unauthenticated
      end

      private def handle_error : String?
        @access_token = nil
        @refresh_token = nil
        @expires_at = nil
        @state = AuthState::Unauthenticated
        handle_unauthenticated
      end

      # --- Cache initialization ---

      private def initialize_state_from_cache
        return unless store = @token_store
        return unless saved = store.load

        @access_token = saved.access_token
        @refresh_token = saved.refresh_token

        if saved.expired?
          @state = saved.refresh_token ? AuthState::Expired : AuthState::Unauthenticated
        else
          @expires_at = if expires_in = saved.expires_in
                          saved.saved_at + expires_in.seconds
                        end
          @state = AuthState::Authenticated
        end
        @scope = saved.scope
      end

      # --- Persistence ---

      private def persist_to_store
        return unless store = @token_store
        token = OAuth2Token.new(
          access_token: @access_token || "",
          expires_in: calculate_expires_in,
          refresh_token: @refresh_token,
          scope: @scope
        )
        store.save(token)
      rescue
        nil
      end

      private def calculate_expires_in : Int32?
        if exp = @expires_at
          remaining = (exp - Time.utc).total_seconds.to_i
          remaining > 0 ? remaining : nil
        end
      end

      # --- Token acquisition ---

      private def fetch_authorization_code_token : String?
        return nil unless @authorization_url

        port = @redirect_port
        if port == 0
          server = HTTP::Server.new do |ctx|
            if code = ctx.request.query_params["code"]?
              @auth_code.try(&.send(code))
              ctx.response.content_type = "text/html"
              ctx.response.print "<html><body><h1>Authorized</h1></body></html>"
            else
              ctx.response.status_code = 400
            end
          end
          addr = server.bind_unused_port
          port = addr.port
          @callback_server = server
          @redirect_port = port
          spawn { server.listen }
        end

        ch = Channel(String).new(1)
        @auth_code = ch

        select
        when code = ch.receive
          response = exchange_code_for_token(code)
          if response && response.success?
            parse_token_response(response.body)
          end
        when timeout(120.seconds)
          nil
        end
      rescue
        nil
      ensure
        @callback_server.try(&.close)
        @callback_server = nil
      end

      private def exchange_code_for_token(code : String) : HTTP::Client::Response?
        uri = URI.parse(@token_url)
        client = HTTP::Client.new(uri)
        headers = HTTP::Headers{
          "Content-Type" => "application/x-www-form-urlencoded",
          "Accept"       => "application/json",
        }
        redirect_uri = "http://localhost:#{@redirect_port}/"
        body = "grant_type=authorization_code" \
               "&code=#{URI.encode_www_form(code)}" \
               "&redirect_uri=#{URI.encode_www_form(redirect_uri)}" \
               "&client_id=#{URI.encode_www_form(@client_id)}" \
               "&client_secret=#{URI.encode_www_form(@client_secret)}"
        client.post(uri.request_target, headers: headers, body: body)
      rescue
        nil
      end

      private def fetch_device_code_token
        device_code = request_device_code
        return unless device_code

        token = poll_for_token(device_code, 60, 5)
        return unless token
        parse_token_response(token)
      end

      private def request_device_code : String?
        return nil unless url = @device_authorization_url
        uri = URI.parse(url)
        client = HTTP::Client.new(uri)
        headers = HTTP::Headers{
          "Content-Type" => "application/x-www-form-urlencoded",
          "Accept"       => "application/json",
        }
        body = "client_id=#{URI.encode_www_form(@client_id)}&scope=#{URI.encode_www_form(@scope || "")}"
        response = client.post(uri.request_target, headers: headers, body: body)
        return nil unless response.success?
        data = JSON.parse(response.body)
        @device_code = data["device_code"].as_s
        @user_code = data["user_code"].as_s
        uri_str = data["verification_uri"].as_s
        puts "\nOpen #{uri_str} and enter code: #{@user_code}\n"
        data["device_code"].as_s
      rescue
        nil
      end

      private def poll_for_token(device_code : String, timeout : Int32, interval : Int32) : String?
        deadline = Time.utc + timeout.seconds
        loop do
          break if Time.utc > deadline
          body = "grant_type=urn%3Aietf%3Aparams%3Aoauth%3Agrant-type%3Adevice_code" \
                 "&device_code=#{URI.encode_www_form(device_code)}" \
                 "&client_id=#{URI.encode_www_form(@client_id)}"
          response = request_token_with_body(body)
          if response && response.success?
            data = JSON.parse(response.body)
            if data["error"]?
              break if data["error"] == "expired_token"
              break if data["error"] == "access_denied"
            else
              return response.body
            end
          end
          sleep interval.seconds
        end
        nil
      rescue
        nil
      end

      private def request_refresh_token : HTTP::Client::Response?
        uri = URI.parse(@token_url)
        client = HTTP::Client.new(uri)
        headers = HTTP::Headers{
          "Content-Type" => "application/x-www-form-urlencoded",
          "Accept"       => "application/json",
        }
        body = "grant_type=refresh_token" \
               "&refresh_token=#{URI.encode_www_form(@refresh_token || "")}" \
               "&client_id=#{URI.encode_www_form(@client_id)}" \
               "&client_secret=#{URI.encode_www_form(@client_secret)}"
        client.post(uri.request_target, headers: headers, body: body)
      rescue
        nil
      end

      private def request_token_with_body(body : String) : HTTP::Client::Response?
        uri = URI.parse(@token_url)
        client = HTTP::Client.new(uri)
        headers = HTTP::Headers{
          "Content-Type" => "application/x-www-form-urlencoded",
          "Accept"       => "application/json",
        }
        client.post(uri.request_target, headers: headers, body: body)
      rescue
        nil
      end

      private def request_token : HTTP::Client::Response?
        uri = URI.parse(@token_url)
        client = HTTP::Client.new(uri)
        headers = HTTP::Headers{
          "Content-Type" => "application/x-www-form-urlencoded",
          "Accept"       => "application/json",
        }
        body = "grant_type=client_credentials" \
               "&client_id=#{URI.encode_www_form(@client_id)}" \
               "&client_secret=#{URI.encode_www_form(@client_secret)}"
        if scope = @scope
          body += "&scope=#{URI.encode_www_form(scope)}"
        end
        client.post(uri.request_target, headers: headers, body: body)
      rescue
        nil
      end

      private def parse_token_response(body : String) : Nil
        data = JSON.parse(body)
        @access_token = data["access_token"].as_s
        if expires_in = data["expires_in"]?.try(&.as_i)
          @expires_at = Time.utc + expires_in.seconds
        end
        @scope = data["scope"]?.try(&.as_s)
        @refresh_token = data["refresh_token"]?.try(&.as_s)
      rescue
        nil
      end

      # --- Helpers ---

      private def token_expired? : Bool
        if exp = @expires_at
          Time.utc >= exp
        else
          false
        end
      end
    end
  end
end
