require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUserSimulationEventInfo
  include Serde::Auto

  property browser : String?
  @[JSON::Field(key: "eventDateTime")]
  property event_date_time : String?
  @[JSON::Field(key: "eventName")]
  property event_name : String?
  @[JSON::Field(key: "ipAddress")]
  property ip_address : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "osPlatformDeviceDetails")]
  property os_platform_device_details : String?
end
