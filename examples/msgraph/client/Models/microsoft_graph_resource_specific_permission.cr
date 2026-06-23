require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphResourceSpecificPermission
  include Serde::Auto

  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property id : String?
  @[JSON::Field(key: "isEnabled")]
  property is_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property value : String?
end
