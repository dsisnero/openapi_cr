require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsMobileMSI < MobileLobApp
  include Serde::Auto

  @[JSON::Field(key: "commandLine")]
  property command_line : String?
  @[JSON::Field(key: "ignoreVersionDetection")]
  property ignore_version_detection : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "productCode")]
  property product_code : String?
  @[JSON::Field(key: "productVersion")]
  property product_version : String?
end
