require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWin32LobAppRestartSettings
  include Serde::Auto

  @[JSON::Field(key: "countdownDisplayBeforeRestartInMinutes")]
  property countdown_display_before_restart_in_minutes : Int32?
  @[JSON::Field(key: "gracePeriodInMinutes")]
  property grace_period_in_minutes : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "restartNotificationSnoozeDurationInMinutes")]
  property restart_notification_snooze_duration_in_minutes : Int32?
end
