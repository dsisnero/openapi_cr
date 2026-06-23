require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSimulationEvent
  include Serde::Auto

  property count : Int32?
  @[JSON::Field(key: "eventName")]
  property event_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
