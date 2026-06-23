require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphUserExperienceAnalyticsDevicePerformance < Entity
  include Serde::Auto

  @[JSON::Field(key: "averageBlueScreens")]
  property average_blue_screens : ReferenceNumeric?
  @[JSON::Field(key: "averageRestarts")]
  property average_restarts : ReferenceNumeric?
  @[JSON::Field(key: "blueScreenCount")]
  property blue_screen_count : Int32?
  @[JSON::Field(key: "bootScore")]
  property boot_score : Int32?
  @[JSON::Field(key: "coreBootTimeInMs")]
  property core_boot_time_in_ms : Int32?
  @[JSON::Field(key: "coreLoginTimeInMs")]
  property core_login_time_in_ms : Int32?
  @[JSON::Field(key: "deviceCount")]
  property device_count : Int32?
  @[JSON::Field(key: "deviceName")]
  property device_name : String?
  @[JSON::Field(key: "diskType")]
  property disk_type : DiskType?
  @[JSON::Field(key: "groupPolicyBootTimeInMs")]
  property group_policy_boot_time_in_ms : Int32?
  @[JSON::Field(key: "groupPolicyLoginTimeInMs")]
  property group_policy_login_time_in_ms : Int32?
  @[JSON::Field(key: "healthStatus")]
  property health_status : UserExperienceAnalyticsHealthState?
  @[JSON::Field(key: "loginScore")]
  property login_score : Int32?
  property manufacturer : String?
  property model : String?
  @[JSON::Field(key: "modelStartupPerformanceScore")]
  property model_startup_performance_score : ReferenceNumeric?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "operatingSystemVersion")]
  property operating_system_version : String?
  @[JSON::Field(key: "responsiveDesktopTimeInMs")]
  property responsive_desktop_time_in_ms : Int32?
  @[JSON::Field(key: "restartCount")]
  property restart_count : Int32?
  @[JSON::Field(key: "startupPerformanceScore")]
  property startup_performance_score : ReferenceNumeric?
end
