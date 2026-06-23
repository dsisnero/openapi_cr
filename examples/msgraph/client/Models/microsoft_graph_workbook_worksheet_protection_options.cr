require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookWorksheetProtectionOptions
  include Serde::Auto

  @[JSON::Field(key: "allowAutoFilter")]
  property allow_auto_filter : Bool?
  @[JSON::Field(key: "allowDeleteColumns")]
  property allow_delete_columns : Bool?
  @[JSON::Field(key: "allowDeleteRows")]
  property allow_delete_rows : Bool?
  @[JSON::Field(key: "allowFormatCells")]
  property allow_format_cells : Bool?
  @[JSON::Field(key: "allowFormatColumns")]
  property allow_format_columns : Bool?
  @[JSON::Field(key: "allowFormatRows")]
  property allow_format_rows : Bool?
  @[JSON::Field(key: "allowInsertColumns")]
  property allow_insert_columns : Bool?
  @[JSON::Field(key: "allowInsertHyperlinks")]
  property allow_insert_hyperlinks : Bool?
  @[JSON::Field(key: "allowInsertRows")]
  property allow_insert_rows : Bool?
  @[JSON::Field(key: "allowPivotTables")]
  property allow_pivot_tables : Bool?
  @[JSON::Field(key: "allowSort")]
  property allow_sort : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
