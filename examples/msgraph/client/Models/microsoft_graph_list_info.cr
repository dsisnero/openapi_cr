require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphListInfo
  include Serde::Auto

  @[JSON::Field(key: "contentTypesEnabled")]
  property content_types_enabled : Bool?
  property hidden : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property template : String?
end
