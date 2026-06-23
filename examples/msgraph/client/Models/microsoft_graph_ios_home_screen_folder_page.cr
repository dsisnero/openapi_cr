require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosHomeScreenFolderPage
  include Serde::Auto

  property apps : Array(JSON::Any)?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
