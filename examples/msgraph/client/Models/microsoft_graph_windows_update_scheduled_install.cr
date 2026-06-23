require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsUpdateScheduledInstall < WindowsUpdateInstallScheduleType
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "scheduledInstallDay")]
  property scheduled_install_day : WeeklySchedule?
  @[JSON::Field(key: "scheduledInstallTime")]
  property scheduled_install_time : String?
end
