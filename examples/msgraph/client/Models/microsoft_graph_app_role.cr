require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAppRole
  include Serde::Auto

  @[JSON::Field(key: "allowedMemberTypes")]
  property allowed_member_types : Array(String)?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property id : String?
  @[JSON::Field(key: "isEnabled")]
  property is_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property origin : String?
  property value : String?
end
