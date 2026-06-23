require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceCompliancePolicySettingStateSummary < Entity
  include Serde::Auto

  @[JSON::Field(key: "compliantDeviceCount")]
  property compliant_device_count : Int32?
  @[JSON::Field(key: "conflictDeviceCount")]
  property conflict_device_count : Int32?
  @[JSON::Field(key: "deviceComplianceSettingStates")]
  property device_compliance_setting_states : Array(JSON::Any)?
  @[JSON::Field(key: "errorDeviceCount")]
  property error_device_count : Int32?
  @[JSON::Field(key: "nonCompliantDeviceCount")]
  property non_compliant_device_count : Int32?
  @[JSON::Field(key: "notApplicableDeviceCount")]
  property not_applicable_device_count : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "platformType")]
  property platform_type : PolicyPlatformType?
  @[JSON::Field(key: "remediatedDeviceCount")]
  property remediated_device_count : Int32?
  property setting : String?
  @[JSON::Field(key: "settingName")]
  property setting_name : String?
  @[JSON::Field(key: "unknownDeviceCount")]
  property unknown_device_count : Int32?
end
