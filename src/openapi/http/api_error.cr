require "http"

module OpenApi
  module Http
    module ApiErrorable
      abstract def status_code : Int32
      abstract def status_code=(@status_code : Int32)
      abstract def response_headers : HTTP::Headers?
      abstract def response_headers=(@response_headers : HTTP::Headers?)
    end

    class ApiError < Exception
      include ApiErrorable

      property status_code : Int32 = 0
      property response_headers : HTTP::Headers?

      def initialize(message : String = "error status code received from the API", @status_code : Int32 = 0)
        super(message)
      end
    end
  end
end
