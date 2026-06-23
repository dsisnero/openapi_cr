require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRegistrationEnforcement
  include Serde::Auto

  @[JSON::Field(key: "authenticationMethodsRegistrationCampaign")]
  property authentication_methods_registration_campaign : AuthenticationMethodsRegistrationCampaign?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
