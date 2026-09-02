require "uri"
require "http"

module OpenApi
  module Http
    CONTENT_TYPE_HEADER = "Content-Type"
    BINARY_CONTENT_TYPE = "application/octet-stream"
    REQUEST_RAW_URL_KEY = "request-raw-url"

    class RequestInfo
      def initialize(
        @http_method : String = "",
        @url_template : String = "",
        @path_parameters : Hash(String, String) = {} of String => String,
        @query_parameters : Hash(String, String)? = nil,
        @headers : HTTP::Headers? = nil,
        @body : Bytes? = nil,
        @options : Array(RequestOption) = [] of RequestOption,
        @uri : URI? = nil,
      )
      end

      getter http_method : String
      getter url_template : String
      getter path_parameters : Hash(String, String)
      getter query_parameters : Hash(String, String)?
      setter query_parameters : Hash(String, String)?
      getter headers : HTTP::Headers?
      getter body : Bytes?
      setter body : Bytes?
      getter options : Array(RequestOption)
      property uri : URI?

      def get_uri : URI?
        return @uri if @uri

        if @url_template.empty?
          return nil
        end

        raw_url = @path_parameters[REQUEST_RAW_URL_KEY]?
        if raw_url && !raw_url.empty?
          @uri = URI.parse(raw_url)
          return @uri
        end

        url = @url_template
        url = url.gsub(/\{\+(.+?)\}/) { |match| @path_parameters[$1]? || match }
        @path_parameters.each { |k, v| url = url.gsub("{#{k}}", URI.encode_path(v)) }
        @uri = URI.parse(url)
        @uri
      rescue
        nil
      end

      def add_header(key : String, value : String)
        h = @headers ||= HTTP::Headers.new
        h.add(key, value)
      end

      def contains_header?(key : String) : Bool
        @headers.try(&.has_key?(key)) || false
      end

      def remove_header(key : String)
        @headers.try(&.delete(key))
      end
    end

    struct RequestOption
      property key : String
      property value : String

      def initialize(@key : String, @value : String)
      end
    end

    # Implemented by generated operation-specific query parameter classes.
    # Hash input remains supported for callers that need dynamic parameters.
    module RequestQueryParameters
      abstract def to_query_parameters : Hash(String, String)
    end

    alias RequestQueryParametersInput = Hash(String, String) | RequestQueryParameters

    struct RequestConfiguration
      property headers : Hash(String, String)?
      property query_parameters : RequestQueryParametersInput?
      property options : Array(RequestOption)?

      def query_parameters_hash : Hash(String, String)?
        case parameters = @query_parameters
        when Hash
          parameters
        when RequestQueryParameters
          parameters.to_query_parameters
        end
      end
    end
  end
end
