require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsUpdateActiveHoursInstall < WindowsUpdateInstallScheduleType
  include Serde::Auto

  @[JSON::Field(key: "activeHoursEnd")]
  property active_hours_end : String?
  @[JSON::Field(key: "activeHoursStart")]
  property active_hours_start : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
