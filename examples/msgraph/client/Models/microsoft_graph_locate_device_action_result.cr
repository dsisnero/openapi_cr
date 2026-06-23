require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphLocateDeviceActionResult < DeviceActionResult
  include Serde::Auto

  @[JSON::Field(key: "deviceLocation")]
  property device_location : DeviceGeoLocation?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
