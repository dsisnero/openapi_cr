require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookChartTitle < Entity
  include Serde::Auto

  property format : WorkbookChartTitleFormat?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property overlay : Bool?
  property text : String?
  property visible : Bool?
end
