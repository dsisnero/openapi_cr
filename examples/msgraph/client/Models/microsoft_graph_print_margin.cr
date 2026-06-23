require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrintMargin
  include Serde::Auto

  property bottom : Int32?
  property left : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property right : Int32?
  property top : Int32?
end
