require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAuthenticationMethodTarget < Entity
  include Serde::Auto

  @[JSON::Field(key: "isRegistrationRequired")]
  property is_registration_required : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "targetType")]
  property target_type : AuthenticationMethodTargetType?
end
