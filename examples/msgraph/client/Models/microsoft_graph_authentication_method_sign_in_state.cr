require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAuthenticationMethodSignInState
  include Serde::Auto

end
