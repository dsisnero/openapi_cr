require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookTable < Entity
  include Serde::Auto

  property columns : Array(JSON::Any)?
  @[JSON::Field(key: "highlightFirstColumn")]
  property highlight_first_column : Bool?
  @[JSON::Field(key: "highlightLastColumn")]
  property highlight_last_column : Bool?
  @[JSON::Field(key: "legacyId")]
  property legacy_id : String?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property rows : Array(JSON::Any)?
  @[JSON::Field(key: "showBandedColumns")]
  property show_banded_columns : Bool?
  @[JSON::Field(key: "showBandedRows")]
  property show_banded_rows : Bool?
  @[JSON::Field(key: "showFilterButton")]
  property show_filter_button : Bool?
  @[JSON::Field(key: "showHeaders")]
  property show_headers : Bool?
  @[JSON::Field(key: "showTotals")]
  property show_totals : Bool?
  property sort : WorkbookTableSort?
  property style : String?
  property worksheet : WorkbookWorksheet?
end
