require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookChartPoint < Entity
  include Serde::Auto

  property format : WorkbookChartPointFormat?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property value : Json?
end
