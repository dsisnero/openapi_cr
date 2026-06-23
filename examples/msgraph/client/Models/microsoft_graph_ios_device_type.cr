require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosDeviceType
  include Serde::Auto

  @[JSON::Field(key: "iPad")]
  property i_pad : Bool?
  @[JSON::Field(key: "iPhoneAndIPod")]
  property i_phone_andi_pod : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
