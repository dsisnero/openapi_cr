require "http"

module Openapi
  module Http
    class ApiError < Exception
      property status_code : Int32 = 0
      property response_headers : HTTP::Headers?

      def initialize(message : String = "API error", @status_code : Int32 = 0)
        super(message)
      end
    end
  end
end
