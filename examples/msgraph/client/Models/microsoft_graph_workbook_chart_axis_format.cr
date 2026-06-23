require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookChartAxisFormat < Entity
  include Serde::Auto

  property font : WorkbookChartFont?
  property line : WorkbookChartLineFormat?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
