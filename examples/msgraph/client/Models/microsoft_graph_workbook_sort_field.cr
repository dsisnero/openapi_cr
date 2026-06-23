require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookSortField
  include Serde::Auto

  property ascending : Bool?
  property color : String?
  @[JSON::Field(key: "dataOption")]
  property data_option : String?
  property icon : WorkbookIcon?
  property key : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "sortOn")]
  property sort_on : String?
end
