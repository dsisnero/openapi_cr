require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookRange < Entity
  include Serde::Auto

  property address : String?
  @[JSON::Field(key: "addressLocal")]
  property address_local : String?
  @[JSON::Field(key: "cellCount")]
  property cell_count : Int32?
  @[JSON::Field(key: "columnCount")]
  property column_count : Int32?
  @[JSON::Field(key: "columnHidden")]
  property column_hidden : Bool?
  @[JSON::Field(key: "columnIndex")]
  property column_index : Int32?
  property format : WorkbookRangeFormat?
  property formulas : Json?
  @[JSON::Field(key: "formulasLocal")]
  property formulas_local : Json?
  @[JSON::Field(key: "formulasR1C1")]
  property formulas_r1_c1 : Json?
  property hidden : Bool?
  @[JSON::Field(key: "numberFormat")]
  property number_format : Json?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "rowCount")]
  property row_count : Int32?
  @[JSON::Field(key: "rowHidden")]
  property row_hidden : Bool?
  @[JSON::Field(key: "rowIndex")]
  property row_index : Int32?
  property sort : WorkbookRangeSort?
  property text : Json?
  @[JSON::Field(key: "valueTypes")]
  property value_types : Json?
  property values : Json?
  property worksheet : WorkbookWorksheet?
end
