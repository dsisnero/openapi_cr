module OpenApi
  module Http
    enum KeyLocation
      QueryParameter
      Header
    end

    class AnonymousAuthenticationProvider
      include AuthenticationProvider

      def authenticate_request(request_info : RequestInfo?, additional_auth_context : Hash(String, String) = {} of String => String)
      end
    end

    class ApiKeyAuthenticationProvider
      include AuthenticationProvider

      @api_key : String
      @parameter_name : String
      @key_location : KeyLocation
      @validator : AllowedHostsValidator

      def initialize(api_key : String, parameter_name : String, key_location : KeyLocation, valid_hosts : Array(String) = [] of String)
        if api_key.empty?
          raise ArgumentError.new("api_key cannot be empty")
        end
        if parameter_name.empty?
          raise ArgumentError.new("parameter_name cannot be empty")
        end
        @api_key = api_key
        @parameter_name = parameter_name
        @key_location = key_location
        @validator = AllowedHostsValidator.new(valid_hosts)
      end

      def authenticate_request(request_info : RequestInfo?, additional_auth_context : Hash(String, String) = {} of String => String)
        raise ArgumentError.new("request cannot be nil") if request_info.nil?

        uri = request_info.get_uri
        return if uri.nil?

        return unless @validator.url_host_allowed?(uri)

        unless uri.scheme == "https"
          raise ArgumentError.new("url scheme must be https")
        end

        case @key_location
        when KeyLocation::QueryParameter
          query = uri.query_params
          query[@parameter_name] = @api_key
          uri.query = query.to_s
          request_info.uri = uri
        when KeyLocation::Header
          request_info.add_header(@parameter_name, @api_key)
        end
      end
    end

    module AccessTokenProvider
      abstract def get_authorization_token(uri : URI, additional_auth_context : Hash(String, String)?) : String?
      abstract def allowed_hosts_validator : AllowedHostsValidator?
    end

    class BaseBearerTokenAuthenticationProvider
      include AuthenticationProvider

      AUTHORIZATION_HEADER = "Authorization"
      CLAIMS_KEY           = "claims"

      @access_token_provider : AccessTokenProvider

      def initialize(@access_token_provider : AccessTokenProvider)
      end

      def authenticate_request(request_info : RequestInfo?, additional_auth_context : Hash(String, String) = {} of String => String)
        raise ArgumentError.new("request cannot be nil") if request_info.nil?

        if additional_auth_context.has_key?(CLAIMS_KEY) &&
           additional_auth_context[CLAIMS_KEY]? &&
           request_info.contains_header?(AUTHORIZATION_HEADER)
          request_info.remove_header(AUTHORIZATION_HEADER)
        end

        unless request_info.contains_header?(AUTHORIZATION_HEADER)
          token = @access_token_provider.get_authorization_token(URI.parse("https://localhost/"), additional_auth_context)
          if token && !token.empty?
            request_info.add_header(AUTHORIZATION_HEADER, "Bearer #{token}")
          end
        end
      end
    end

    class BearerTokenAccessTokenProvider
      include AccessTokenProvider

      def initialize(@token : String)
      end

      def get_authorization_token(uri : URI, additional_auth_context : Hash(String, String)?) : String?
        @token
      end

      def allowed_hosts_validator : AllowedHostsValidator?
        nil
      end
    end

    class EnvAccessTokenProvider
      include AccessTokenProvider

      def initialize(@env_var : String = "MS_GRAPH_TOKEN")
      end

      def get_authorization_token(uri : URI, additional_auth_context : Hash(String, String)?) : String?
        if value = ENV[@env_var]?
          stripped = value.strip
          stripped.empty? ? nil : stripped
        end
      end

      def allowed_hosts_validator : AllowedHostsValidator?
        nil
      end
    end
  end
end
