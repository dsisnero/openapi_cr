require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrint
  include Serde::Auto

  property connectors : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property operations : Array(JSON::Any)?
  property printers : Array(JSON::Any)?
  property services : Array(JSON::Any)?
  property settings : PrintSettings?
  property shares : Array(JSON::Any)?
  @[JSON::Field(key: "taskDefinitions")]
  property task_definitions : Array(JSON::Any)?
end
