require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceCompliancePolicyState < Entity
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "platformType")]
  property platform_type : PolicyPlatformType?
  @[JSON::Field(key: "settingCount")]
  property setting_count : Int32?
  @[JSON::Field(key: "settingStates")]
  property setting_states : DeviceCompliancePolicySettingState?
  property state : ComplianceStatus?
  property version : Int32?
end
