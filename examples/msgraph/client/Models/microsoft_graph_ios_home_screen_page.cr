require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosHomeScreenPage
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property icons : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
