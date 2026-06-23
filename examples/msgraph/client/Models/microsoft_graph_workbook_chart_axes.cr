require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookChartAxes < Entity
  include Serde::Auto

  @[JSON::Field(key: "categoryAxis")]
  property category_axis : WorkbookChartAxis?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "seriesAxis")]
  property series_axis : WorkbookChartAxis?
  @[JSON::Field(key: "valueAxis")]
  property value_axis : WorkbookChartAxis?
end
