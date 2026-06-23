require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindows10TeamGeneralConfiguration < DeviceConfiguration
  include Serde::Auto

  @[JSON::Field(key: "azureOperationalInsightsBlockTelemetry")]
  property azure_operational_insights_block_telemetry : Bool?
  @[JSON::Field(key: "azureOperationalInsightsWorkspaceId")]
  property azure_operational_insights_workspace_id : String?
  @[JSON::Field(key: "azureOperationalInsightsWorkspaceKey")]
  property azure_operational_insights_workspace_key : String?
  @[JSON::Field(key: "connectAppBlockAutoLaunch")]
  property connect_app_block_auto_launch : Bool?
  @[JSON::Field(key: "maintenanceWindowBlocked")]
  property maintenance_window_blocked : Bool?
  @[JSON::Field(key: "maintenanceWindowDurationInHours")]
  property maintenance_window_duration_in_hours : Int32?
  @[JSON::Field(key: "maintenanceWindowStartTime")]
  property maintenance_window_start_time : String?
  @[JSON::Field(key: "miracastBlocked")]
  property miracast_blocked : Bool?
  @[JSON::Field(key: "miracastChannel")]
  property miracast_channel : MiracastChannel?
  @[JSON::Field(key: "miracastRequirePin")]
  property miracast_require_pin : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "settingsBlockMyMeetingsAndFiles")]
  property settings_block_my_meetings_and_files : Bool?
  @[JSON::Field(key: "settingsBlockSessionResume")]
  property settings_block_session_resume : Bool?
  @[JSON::Field(key: "settingsBlockSigninSuggestions")]
  property settings_block_signin_suggestions : Bool?
  @[JSON::Field(key: "settingsDefaultVolume")]
  property settings_default_volume : Int32?
  @[JSON::Field(key: "settingsScreenTimeoutInMinutes")]
  property settings_screen_timeout_in_minutes : Int32?
  @[JSON::Field(key: "settingsSessionTimeoutInMinutes")]
  property settings_session_timeout_in_minutes : Int32?
  @[JSON::Field(key: "settingsSleepTimeoutInMinutes")]
  property settings_sleep_timeout_in_minutes : Int32?
  @[JSON::Field(key: "welcomeScreenBackgroundImageUrl")]
  property welcome_screen_background_image_url : String?
  @[JSON::Field(key: "welcomeScreenBlockAutomaticWakeUp")]
  property welcome_screen_block_automatic_wake_up : Bool?
  @[JSON::Field(key: "welcomeScreenMeetingInformation")]
  property welcome_screen_meeting_information : WelcomeScreenMeetingInformation?
end
