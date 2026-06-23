require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAttackSimulationUser
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property email : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "userId")]
  property user_id : String?
end
