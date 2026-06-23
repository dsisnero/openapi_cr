require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphWorkbookChart < Entity
  include Serde::Auto

  property axes : WorkbookChartAxes?
  @[JSON::Field(key: "dataLabels")]
  property data_labels : WorkbookChartDataLabels?
  property format : WorkbookChartAreaFormat?
  property height : ReferenceNumeric?
  property left : ReferenceNumeric?
  property legend : WorkbookChartLegend?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property series : Array(JSON::Any)?
  property title : WorkbookChartTitle?
  property top : ReferenceNumeric?
  property width : ReferenceNumeric?
  property worksheet : WorkbookWorksheet?
end
