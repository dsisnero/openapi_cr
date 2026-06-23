require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAuthenticationFlowsPolicy < Entity
  include Serde::Auto

  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "selfServiceSignUp")]
  property self_service_sign_up : SelfServiceSignUpAuthenticationFlowConfiguration?
end
