require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookChartAxisTitle < Entity
  include Serde::Auto

  property format : WorkbookChartAxisTitleFormat?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property text : String?
  property visible : Bool?
end
