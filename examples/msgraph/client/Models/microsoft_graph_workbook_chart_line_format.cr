require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookChartLineFormat < Entity
  include Serde::Auto

  property color : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
