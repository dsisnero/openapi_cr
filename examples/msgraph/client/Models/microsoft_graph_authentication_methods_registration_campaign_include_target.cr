require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAuthenticationMethodsRegistrationCampaignIncludeTarget
  include Serde::Auto

  property id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "targetType")]
  property target_type : AuthenticationMethodTargetType?
  @[JSON::Field(key: "targetedAuthenticationMethod")]
  property targeted_authentication_method : String?
end
