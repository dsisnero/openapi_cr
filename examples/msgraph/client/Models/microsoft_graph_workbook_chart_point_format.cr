require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookChartPointFormat < Entity
  include Serde::Auto

  property fill : WorkbookChartFill?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
