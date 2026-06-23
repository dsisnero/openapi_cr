require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrintTask < Entity
  include Serde::Auto

  property definition : PrintTaskDefinition?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "parentUrl")]
  property parent_url : String?
  property status : PrintTaskStatus?
  property trigger : PrintTaskTrigger?
end
