module OpenapiCr
  module Http
    class AnonymousAuthenticationProvider
      include AuthenticationProvider

      def authenticate_request(request_info : RequestInfo, additional_auth_context : Hash(String, String) = {} of String => String)
      end
    end

    class ApiKeyAuthenticationProvider
      include AuthenticationProvider

      def initialize(@api_key : String, @header_name : String = "Authorization", @prefix : String = "Bearer")
      end

      def authenticate_request(request_info : RequestInfo, additional_auth_context : Hash(String, String) = {} of String => String)
        headers = request_info.headers ||= {} of String => String
        headers[@header_name] = "#{@prefix} #{@api_key}"
      end
    end
  end
end
