require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphVppLicensingType
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "supportsDeviceLicensing")]
  property supports_device_licensing : Bool?
  @[JSON::Field(key: "supportsUserLicensing")]
  property supports_user_licensing : Bool?
end
