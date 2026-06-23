require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookChartAxis < Entity
  include Serde::Auto

  property format : WorkbookChartAxisFormat?
  @[JSON::Field(key: "majorGridlines")]
  property major_gridlines : WorkbookChartGridlines?
  @[JSON::Field(key: "majorUnit")]
  property major_unit : Json?
  property maximum : Json?
  property minimum : Json?
  @[JSON::Field(key: "minorGridlines")]
  property minor_gridlines : WorkbookChartGridlines?
  @[JSON::Field(key: "minorUnit")]
  property minor_unit : Json?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property title : WorkbookChartAxisTitle?
end
