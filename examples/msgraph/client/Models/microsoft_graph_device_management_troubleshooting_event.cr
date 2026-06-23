require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceManagementTroubleshootingEvent < Entity
  include Serde::Auto

  @[JSON::Field(key: "correlationId")]
  property correlation_id : String?
  @[JSON::Field(key: "eventDateTime")]
  property event_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
