require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosUpdateConfiguration < DeviceConfiguration
  include Serde::Auto

  @[JSON::Field(key: "activeHoursEnd")]
  property active_hours_end : String?
  @[JSON::Field(key: "activeHoursStart")]
  property active_hours_start : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "scheduledInstallDays")]
  property scheduled_install_days : Array(JSON::Any)?
  @[JSON::Field(key: "utcTimeOffsetInMinutes")]
  property utc_time_offset_in_minutes : Int32?
end
