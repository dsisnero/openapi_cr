require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookChartDataLabelFormat < Entity
  include Serde::Auto

  property fill : WorkbookChartFill?
  property font : WorkbookChartFont?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
