require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIdentitySecurityDefaultsEnforcementPolicy < PolicyBase
  include Serde::Auto

  @[JSON::Field(key: "isEnabled")]
  property is_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
