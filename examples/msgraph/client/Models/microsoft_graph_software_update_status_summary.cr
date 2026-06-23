require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSoftwareUpdateStatusSummary < Entity
  include Serde::Auto

  @[JSON::Field(key: "compliantDeviceCount")]
  property compliant_device_count : Int32?
  @[JSON::Field(key: "compliantUserCount")]
  property compliant_user_count : Int32?
  @[JSON::Field(key: "conflictDeviceCount")]
  property conflict_device_count : Int32?
  @[JSON::Field(key: "conflictUserCount")]
  property conflict_user_count : Int32?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "errorDeviceCount")]
  property error_device_count : Int32?
  @[JSON::Field(key: "errorUserCount")]
  property error_user_count : Int32?
  @[JSON::Field(key: "nonCompliantDeviceCount")]
  property non_compliant_device_count : Int32?
  @[JSON::Field(key: "nonCompliantUserCount")]
  property non_compliant_user_count : Int32?
  @[JSON::Field(key: "notApplicableDeviceCount")]
  property not_applicable_device_count : Int32?
  @[JSON::Field(key: "notApplicableUserCount")]
  property not_applicable_user_count : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "remediatedDeviceCount")]
  property remediated_device_count : Int32?
  @[JSON::Field(key: "remediatedUserCount")]
  property remediated_user_count : Int32?
  @[JSON::Field(key: "unknownDeviceCount")]
  property unknown_device_count : Int32?
  @[JSON::Field(key: "unknownUserCount")]
  property unknown_user_count : Int32?
end
