require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookRangeView < Entity
  include Serde::Auto

  @[JSON::Field(key: "cellAddresses")]
  property cell_addresses : Json?
  @[JSON::Field(key: "columnCount")]
  property column_count : Int32?
  property formulas : Json?
  @[JSON::Field(key: "formulasLocal")]
  property formulas_local : Json?
  @[JSON::Field(key: "formulasR1C1")]
  property formulas_r1_c1 : Json?
  property index : Int32?
  @[JSON::Field(key: "numberFormat")]
  property number_format : Json?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "rowCount")]
  property row_count : Int32?
  property rows : Array(JSON::Any)?
  property text : Json?
  @[JSON::Field(key: "valueTypes")]
  property value_types : Json?
  property values : Json?
end
