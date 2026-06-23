require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookChartSeries < Entity
  include Serde::Auto

  property format : WorkbookChartSeriesFormat?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property points : Array(JSON::Any)?
end
