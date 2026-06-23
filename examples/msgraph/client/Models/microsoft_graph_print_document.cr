require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrintDocument < Entity
  include Serde::Auto

  @[JSON::Field(key: "contentType")]
  property content_type : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property size : Int32?
end
