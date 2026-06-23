require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceExchangeAccessStateSummary
  include Serde::Auto

  @[JSON::Field(key: "allowedDeviceCount")]
  property allowed_device_count : Int32?
  @[JSON::Field(key: "blockedDeviceCount")]
  property blocked_device_count : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "quarantinedDeviceCount")]
  property quarantined_device_count : Int32?
  @[JSON::Field(key: "unavailableDeviceCount")]
  property unavailable_device_count : Int32?
  @[JSON::Field(key: "unknownDeviceCount")]
  property unknown_device_count : Int32?
end
