require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMicrosoftAuthenticatorAuthenticationMethodTarget < AuthenticationMethodTarget
  include Serde::Auto

  @[JSON::Field(key: "authenticationMode")]
  property authentication_mode : MicrosoftAuthenticatorAuthenticationMode?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
