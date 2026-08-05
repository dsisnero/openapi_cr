require "http"
require "json"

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

      def initialize(pull : JSON::PullParser)
        pull.read_object do |key|
          case key
          when "status_code"
            @status_code = pull.read_int.to_i32
          when "response_headers"
            pull.skip
          else
            pull.skip
          end
        end
      end

      def self.from_json(string_or_io : String | IO)
        new(JSON::PullParser.new(string_or_io))
      end
    end
  end
end
