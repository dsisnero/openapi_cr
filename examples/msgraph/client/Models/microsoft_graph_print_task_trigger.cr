require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrintTaskTrigger < Entity
  include Serde::Auto

  property definition : PrintTaskDefinition?
  property event : PrintEvent?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
