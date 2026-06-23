require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDetectedApp < Entity
  include Serde::Auto

  @[JSON::Field(key: "deviceCount")]
  property device_count : Int32?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "managedDevices")]
  property managed_devices : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property platform : DetectedAppPlatformType?
  property publisher : String?
  @[JSON::Field(key: "sizeInByte")]
  property size_in_byte : Int32?
  property version : String?
end
