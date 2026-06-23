require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMacOSCustomConfiguration < DeviceConfiguration
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property payload : Bytes?
  @[JSON::Field(key: "payloadFileName")]
  property payload_file_name : String?
  @[JSON::Field(key: "payloadName")]
  property payload_name : String?
end
