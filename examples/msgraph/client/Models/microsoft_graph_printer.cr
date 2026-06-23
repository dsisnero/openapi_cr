require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrinter < PrinterBase
  include Serde::Auto

  property connectors : Array(JSON::Any)?
  @[JSON::Field(key: "hasPhysicalDevice")]
  property has_physical_device : Bool?
  @[JSON::Field(key: "isShared")]
  property is_shared : Bool?
  @[JSON::Field(key: "lastSeenDateTime")]
  property last_seen_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "registeredDateTime")]
  property registered_date_time : String?
  property shares : Array(JSON::Any)?
  @[JSON::Field(key: "taskTriggers")]
  property task_triggers : Array(JSON::Any)?
end
