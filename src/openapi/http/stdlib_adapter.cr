require "http/client"

module Openapi
  module Http
    class StdlibRequestAdapter
      include RequestAdapter

      @client : HTTP::Client
      @base_url : String
      @parse_node_factory : ParseNodeFactory?
      @serialization_writer_factory : SerializationWriterFactory?

      def initialize(base_url : String, @auth_provider : AuthenticationProvider? = nil)
        uri = URI.parse(base_url)
        if host = uri.host
          @client = HTTP::Client.new(host, uri.port || 80)
        else
          raise ArgumentError.new("base_url must include a host")
        end
        @client.tls = true if uri.scheme == "https"
        @base_url = base_url
      end

      def send(request_info : RequestInfo, type : T.class, error_mappings : ErrorMappings = {} of String => Parsable.class) : Channel forall T
        channel = Channel(T).new(1)
        spawn do
          begin
            authenticate(request_info)
            response = execute(request_info)
            if response.success?
              value = parse_response(response, type)
              channel.send(value)
            elsif error_type = resolve_error(response.status_code, error_mappings)
              value = parse_response(response, error_type)
              channel.send(value.as(T))
            else
              channel.close
            end
          rescue ex
            channel.close
          end
        end
        channel
      end

      def send_collection(request_info : RequestInfo, type : T.class, error_mappings : ErrorMappings = {} of String => Parsable.class) : Channel forall T
        channel = Channel(Array(T)).new(1)
        spawn do
          begin
            authenticate(request_info)
            response = execute(request_info)
            if response.success?
              values = parse_collection_response(response, type)
              channel.send(values)
            else
              channel.close
            end
          rescue ex
            channel.close
          end
        end
        channel
      end

      def send_no_content(request_info : RequestInfo, error_mappings : ErrorMappings = {} of String => Parsable.class) : Channel
        channel = Channel(Nil).new(1)
        spawn do
          begin
            authenticate(request_info)
            execute(request_info)
            channel.send(nil)
          rescue ex
            channel.close
          end
        end
        channel
      end

      def send_primitive(request_info : RequestInfo, primitive_type : String, error_mappings : ErrorMappings = {} of String => Parsable.class) : Channel
        Channel.new(1)
      end

      def send_stream(request_info : RequestInfo, error_mappings : ErrorMappings = {} of String => Parsable.class) : Channel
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
        raise "serialization writer factory not configured"
      end

      def parse_node_factory : ParseNodeFactory
        raise "parse node factory not configured"
      end

      def base_url : String
        @base_url
      end

      def base_url=(value : String)
        @base_url = value
      end

      def enable_backing_store(backing_store : BackingStore)
      end

      private def execute(request_info : RequestInfo) : HTTP::Client::Response
        url = resolve_url(request_info)
        @client.exec(request_info.http_method, url, headers: request_info.headers || HTTP::Headers.new)
      end

      private def resolve_url(request_info : RequestInfo) : String
        url = request_info.url_template
        request_info.path_parameters.each { |k, v| url = url.gsub("{#{k}}", URI.encode(v)) }
        url
      end

      private def authenticate(request_info : RequestInfo)
        @auth_provider.try(&.authenticate_request(request_info))
      end

      private def parse_response(response : HTTP::Client::Response, type : T.class) : T forall T
        JSON.parse(response.body).as(T)
      end

      private def parse_collection_response(response : HTTP::Client::Response, type : T.class) : Array(T) forall T
        JSON.parse(response.body).as(Array(T))
      end

      private def resolve_error(status_code : Int32, error_mappings : ErrorMappings)
        code_str = status_code.to_s
        error_mappings.each do |pattern, type|
          return type if pattern == code_str
          return type if pattern.ends_with?("XX") && code_str[0] == pattern[0]
        end
        nil
      end
    end
  end
end
