require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookWorksheet < Entity
  include Serde::Auto

  property charts : Array(JSON::Any)?
  property name : String?
  property names : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "pivotTables")]
  property pivot_tables : Array(JSON::Any)?
  property position : Int32?
  property protection : WorkbookWorksheetProtection?
  property tables : Array(JSON::Any)?
  property visibility : String?
end
