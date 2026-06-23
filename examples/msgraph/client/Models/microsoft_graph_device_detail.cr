require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceDetail
  include Serde::Auto

  property browser : String?
  @[JSON::Field(key: "deviceId")]
  property device_id : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "isCompliant")]
  property is_compliant : Bool?
  @[JSON::Field(key: "isManaged")]
  property is_managed : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "operatingSystem")]
  property operating_system : String?
  @[JSON::Field(key: "trustType")]
  property trust_type : String?
end
