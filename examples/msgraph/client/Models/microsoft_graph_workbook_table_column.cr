require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookTableColumn < Entity
  include Serde::Auto

  property filter : WorkbookFilter?
  property index : Int32?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property values : Json?
end
