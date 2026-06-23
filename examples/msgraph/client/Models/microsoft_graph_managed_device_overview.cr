require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedDeviceOverview < Entity
  include Serde::Auto

  @[JSON::Field(key: "deviceExchangeAccessStateSummary")]
  property device_exchange_access_state_summary : DeviceExchangeAccessStateSummary?
  @[JSON::Field(key: "deviceOperatingSystemSummary")]
  property device_operating_system_summary : DeviceOperatingSystemSummary?
  @[JSON::Field(key: "dualEnrolledDeviceCount")]
  property dual_enrolled_device_count : Int32?
  @[JSON::Field(key: "enrolledDeviceCount")]
  property enrolled_device_count : Int32?
  @[JSON::Field(key: "mdmEnrolledCount")]
  property mdm_enrolled_count : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
