require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookChartGridlinesFormat < Entity
  include Serde::Auto

  property line : WorkbookChartLineFormat?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
