require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceOperatingSystemSummary
  include Serde::Auto

  @[JSON::Field(key: "androidCorporateWorkProfileCount")]
  property android_corporate_work_profile_count : Int32?
  @[JSON::Field(key: "androidCount")]
  property android_count : Int32?
  @[JSON::Field(key: "androidDedicatedCount")]
  property android_dedicated_count : Int32?
  @[JSON::Field(key: "androidDeviceAdminCount")]
  property android_device_admin_count : Int32?
  @[JSON::Field(key: "androidFullyManagedCount")]
  property android_fully_managed_count : Int32?
  @[JSON::Field(key: "androidWorkProfileCount")]
  property android_work_profile_count : Int32?
  @[JSON::Field(key: "configMgrDeviceCount")]
  property config_mgr_device_count : Int32?
  @[JSON::Field(key: "iosCount")]
  property ios_count : Int32?
  @[JSON::Field(key: "macOSCount")]
  property macos_count : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "unknownCount")]
  property unknown_count : Int32?
  @[JSON::Field(key: "windowsCount")]
  property windows_count : Int32?
  @[JSON::Field(key: "windowsMobileCount")]
  property windows_mobile_count : Int32?
end
