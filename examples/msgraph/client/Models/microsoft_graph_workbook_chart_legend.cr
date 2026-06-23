require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookChartLegend < Entity
  include Serde::Auto

  property format : WorkbookChartLegendFormat?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property overlay : Bool?
  property position : String?
  property visible : Bool?
end
