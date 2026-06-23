require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookChartAxisTitleFormat < Entity
  include Serde::Auto

  property font : WorkbookChartFont?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
