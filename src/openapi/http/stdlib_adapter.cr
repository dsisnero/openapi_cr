require "http/client"
require "xml"
require "../../serde"
require "./serde_extensions"

module OpenApi
  module Http
    class StdlibRequestAdapter
      include RequestAdapter

      @base_url : String
      @parse_node_factory : ParseNodeFactory?
      @serialization_writer_factory : SerializationWriterFactory?
      @backing_store_factory : BackingStoreFactoryProc?
      @serde_registry : Serde::Registry?
      getter backing_store_factory : BackingStoreFactoryProc?
      getter serde_registry : Serde::Registry?

      def serializer_for(content_type : String) : Serde::Serializer
        reg = @serde_registry || raise "serde registry not configured"
        reg.serializer_for(content_type)
      end

      def deserializer_for(content_type : String, body : Bytes) : Serde::Deserializer
        reg = @serde_registry || raise "serde registry not configured"
        reg.deserializer_for(content_type, body)
      end

      def initialize(base_url : String = "", *, @auth_provider : AuthenticationProvider? = nil,
                     @parse_node_factory : ParseNodeFactory? = nil,
                     @serialization_writer_factory : SerializationWriterFactory? = nil,
                     @serde_registry : Serde::Registry? = nil,
                     @max_retries : Int32 = 3,
                     @retry_delay : Float64 = 1.0,
                     @max_redirects : Int32 = 5,
                     @telemetry : RequestTelemetry? = nil)
        @base_url = base_url
      end

      def send(request_info : RequestInfo, type : T.class) : Channel forall T
        channel = Channel(T).new(1)
        spawn do
          begin
            authenticate(request_info)
            response = execute(request_info)
            unless response.success?
              raise_error(response)
            end
            value = parse_response(response, type)
            channel.send(value)
          rescue ex
            channel.close
          end
        end
        channel
      end

      def send(request_info : RequestInfo, type : T.class, error_mappings : Hash(String, ErrorFactory)) : Channel forall T
        channel = Channel(T).new(1)
        spawn do
          begin
            authenticate(request_info)
            response = execute(request_info)
            unless response.success?
              raise_error_from_response(response, error_mappings)
            end
            value = parse_response(response, type)
            channel.send(value)
          rescue ex
            channel.close
          end
        end
        channel
      end

      def send_collection(request_info : RequestInfo, type : T.class) : Channel forall T
        channel = Channel(Array(T)).new(1)
        spawn do
          begin
            authenticate(request_info)
            response = execute(request_info)
            unless response.success?
              raise_error(response)
            end
            values = parse_collection_response(response, type)
            channel.send(values)
          rescue ex
            channel.close
          end
        end
        channel
      end

      def send_collection(request_info : RequestInfo, type : T.class, error_mappings : Hash(String, ErrorFactory)) : Channel forall T
        channel = Channel(Array(T)).new(1)
        spawn do
          begin
            authenticate(request_info)
            response = execute(request_info)
            unless response.success?
              raise_error_from_response(response, error_mappings)
            end
            values = parse_collection_response(response, type)
            channel.send(values)
          rescue ex
            channel.close
          end
        end
        channel
      end

      def send_no_content(request_info : RequestInfo) : Channel(Success)
        channel = Channel(Success).new(1)
        spawn do
          begin
            authenticate(request_info)
            response = execute(request_info)
            unless response.success?
              raise_error(response)
            end
            channel.send(Success::NoContent)
          rescue ex
            channel.close
          end
        end
        channel
      end

      def send_no_content(request_info : RequestInfo, error_mappings : Hash(String, ErrorFactory)) : Channel(Success)
        channel = Channel(Success).new(1)
        spawn do
          begin
            authenticate(request_info)
            response = execute(request_info)
            unless response.success?
              raise_error_from_response(response, error_mappings)
            end
            channel.send(Success::NoContent)
          rescue ex
            channel.close
          end
        end
        channel
      end

      def send_primitive(request_info : RequestInfo, primitive_type : String) : Channel(Success)
        Channel(Success).new(1)
      end

      def send_primitive(request_info : RequestInfo, primitive_type : String, error_mappings : Hash(String, ErrorFactory)) : Channel(Success)
        Channel(Success).new(1)
      end

      def send_stream(request_info : RequestInfo) : Channel(IO)
        channel = Channel(IO).new(1)
        spawn do
          begin
            authenticate(request_info)
            response = execute(request_info)
            if response.success?
              channel.send(IO::Memory.new(response.body))
            else
              channel.close
            end
          rescue ex
            channel.close
          end
        end
        channel
      end

      def send_stream(request_info : RequestInfo, error_mappings : Hash(String, ErrorFactory)) : Channel(IO)
        channel = Channel(IO).new(1)
        spawn do
          begin
            authenticate(request_info)
            response = execute(request_info)
            if response.success?
              channel.send(IO::Memory.new(response.body))
            else
              channel.close
            end
          rescue ex
            channel.close
          end
        end
        channel
      end

      def serialization_writer_factory : SerializationWriterFactory
        @serialization_writer_factory || raise "serialization writer factory not configured"
      end

      def parse_node_factory : ParseNodeFactory
        @parse_node_factory || raise "parse node factory not configured"
      end

      def base_url : String
        @base_url
      end

      def base_url=(value : String)
        @base_url = value
      end

      def enable_backing_store(backing_store_factory : BackingStoreFactoryProc)
        @backing_store_factory = backing_store_factory
      end

      private def execute(request_info : RequestInfo) : HTTP::Client::Response
        retries = 0
        redirects = 0
        url = resolve_url(request_info)
        @telemetry.try(&.request_started(request_info.http_method, url))

        begin
          loop do
            STDERR.puts "HTTP #{request_info.http_method} #{url}"
            response = HTTP::Client.exec(request_info.http_method, url, headers: request_info.headers || HTTP::Headers.new, body: request_info.body)
            STDERR.puts "  → #{response.status_code} (#{response.body.size} bytes)"

            if redirect?(response.status_code) && redirects < @max_redirects
              if location = response.headers["Location"]?
                redirects += 1
                url = resolve_redirect_url(url, location)
                next
              end
            end

            break response unless retryable?(response.status_code) && retries < @max_retries

            retries += 1
            delay = retry_after(response) || (@retry_delay * (2 ** (retries - 1)))
            sleep delay.seconds if delay > 0
          end.tap { |response| @telemetry.try(&.response_received(response.status_code, response.body.size)) }
        rescue ex
          @telemetry.try(&.request_failed(ex))
          raise ex
        end
      end

      private def retryable?(status_code : Int32) : Bool
        {429, 503, 504}.includes?(status_code)
      end

      private def retry_after(response : HTTP::Client::Response) : Float64?
        if val = response.headers["Retry-After"]?
          val.to_f64?
        end
      end

      private def redirect?(status_code : Int32) : Bool
        {301, 302, 303, 307, 308}.includes?(status_code)
      end

      private def resolve_redirect_url(current_url : String, location : String) : String
        return location if location.starts_with?("http://") || location.starts_with?("https://")

        current_uri = URI.parse(current_url)
        origin = String.build do |io|
          io << current_uri.scheme << "://" << current_uri.host
          if port = current_uri.port
            io << ':' << port
          end
        end
        location.starts_with?("/") ? "#{origin}#{location}" : "#{origin}/#{location}"
      end

      private def resolve_url(request_info : RequestInfo) : String
        url = request_info.url_template
        url = url.gsub(/\{\+(.+?)\}/) { |match, regex_md|
          name = regex_md[1]
          request_info.path_parameters[name]? || (name == "baseurl" ? @base_url : match)
        }
        url = url.gsub(/\{\?([^}]*)\}/) { |_match, regex_md|
          params = regex_md[1].split(',')
          built = params.compact_map { |name|
            val = request_info.query_parameters.try(&.[name]?)
            next if val.nil? || val.empty?
            "#{URI.encode_www_form(name)}=#{URI.encode_www_form(val)}"
          }
          built.empty? ? "" : "?#{built.join("&")}"
        }
        url = url.gsub(/\{\&[^}]*\}/, "")
        request_info.path_parameters.each { |k, v| url = url.gsub("{#{k}}", URI.encode_path(v)) }
        url
      end

      private def authenticate(request_info : RequestInfo)
        @auth_provider.try(&.authenticate_request(request_info))
      end

      private def parse_response(response : HTTP::Client::Response, type : String.class) : String
        ct = response.content_type
        if ct && ct.starts_with?("text/plain")
          response.body
        else
          response.body
        end
      end

      # Older generated clients pass Array(T) to `send` directly. Arrays do not
      # implement Serde::Auto.deserialize, so preserve that public API while
      # parsing their elements through Crystal's JSON support.
      private def parse_response(response : HTTP::Client::Response, type : Array(T).class) : Array(T) forall T
        Array(T).from_json(response.body)
      end

      private def parse_response(response : HTTP::Client::Response, type : T.class) : T forall T
        {% if T.stringify.starts_with?("Array(") %}
          return T.from_json(response.body)
        {% end %}

        ct = response.content_type
        if ct && ct.starts_with?("text/plain")
          parse_text_response(response, type)
        elsif reg = @serde_registry
          ct = ct || "application/json"
          d = reg.deserializer_for(ct, response.body.to_slice)
          type.deserialize(d)
        else
          T.from_json(response.body)
        end
      end

      private def parse_text_response(response : HTTP::Client::Response, type : String.class) : String
        response.body
      end

      private def parse_text_response(response : HTTP::Client::Response, type : T.class) : T forall T
        T.from_json(response.body)
      end

      def parse_form(body : String) : HTTP::Params
        HTTP::Params.parse(body)
      end

      def parse_xml(body : String) : XML::Node
        XML.parse(body)
      end

      private def parse_collection_response(response : HTTP::Client::Response, type : T.class) : Array(T) forall T
        if text_plain?(response)
          parse_text_collection(response, type)
        else
          Array(T).from_json(response.body)
        end
      end

      private def parse_text_collection(response : HTTP::Client::Response, type : String.class) : Array(String)
        [response.body]
      end

      private def parse_text_collection(response : HTTP::Client::Response, type : T.class) : Array(T) forall T
        Array(T).from_json(response.body)
      end

      private def text_plain?(response : HTTP::Client::Response) : Bool
        ct = response.content_type
        ct.try(&.starts_with?("text/plain")) || false
      end

      private def resolve_error(status_code : Int32, error_mappings : Hash(String, ErrorFactory)) : ErrorFactory?
        code_str = status_code.to_s
        error_mappings.each do |pattern, factory|
          return factory if pattern == code_str
          return factory if pattern.ends_with?("XX") && code_str[0] == pattern[0]
        end
        nil
      end

      private def raise_error(response : HTTP::Client::Response) : Nil
        raise ApiError.new("HTTP #{response.status_code}", status_code: response.status_code)
      end

      private def raise_error_from_response(response : HTTP::Client::Response, error_mappings : Hash(String, ErrorFactory)) : Nil
        factory = resolve_error(response.status_code, error_mappings)
        if factory
          begin
            error_instance = factory.call(response.body)
            error_instance.status_code = response.status_code
            raise error_instance
          rescue ex : ApiError
            raise ex
          rescue
          end
        end
        raise ApiError.new("HTTP #{response.status_code}", status_code: response.status_code)
      end
    end
  end
end
