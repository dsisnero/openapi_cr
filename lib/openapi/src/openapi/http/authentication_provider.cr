module OpenApi
  module Http
    module AuthenticationProvider
      abstract def authenticate_request(request_info : RequestInfo?, additional_auth_context : Hash(String, String) = {} of String => String)
    end
  end
end
