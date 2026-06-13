module Openapi
  module Http
    struct RequestInfo
      def initialize(
        @http_method : String = "",
        @url_template : String = "",
        @path_parameters : Hash(String, String) = {} of String => String,
        @query_parameters : Hash(String, String)? = nil,
        @headers : Hash(String, String)? = nil,
        @body : Bytes? = nil,
        @options : Array(RequestOption) = [] of RequestOption,
      )
      end

      getter http_method : String
      getter url_template : String
      getter path_parameters : Hash(String, String)
      getter query_parameters : Hash(String, String)?
      getter headers : Hash(String, String)?
      getter body : Bytes?
      getter options : Array(RequestOption)
    end

    struct RequestOption
      property key : String
      property value : String

      def initialize(@key : String, @value : String)
      end
    end

    struct RequestConfiguration
      property headers : Hash(String, String)?
      property query_parameters : Parsable?
      property options : Array(RequestOption)?
    end
  end
end
