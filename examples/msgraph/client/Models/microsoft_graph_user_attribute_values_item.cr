require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUserAttributeValuesItem
  include Serde::Auto

  @[JSON::Field(key: "isDefault")]
  property is_default : Bool?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property value : String?
end
