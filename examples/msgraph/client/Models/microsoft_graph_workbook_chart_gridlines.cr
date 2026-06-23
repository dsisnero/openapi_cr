require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookChartGridlines < Entity
  include Serde::Auto

  property format : WorkbookChartGridlinesFormat?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property visible : Bool?
end
