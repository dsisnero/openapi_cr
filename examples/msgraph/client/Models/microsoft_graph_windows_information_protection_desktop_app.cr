require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsInformationProtectionDesktopApp < WindowsInformationProtectionApp
  include Serde::Auto

  @[JSON::Field(key: "binaryName")]
  property binary_name : String?
  @[JSON::Field(key: "binaryVersionHigh")]
  property binary_version_high : String?
  @[JSON::Field(key: "binaryVersionLow")]
  property binary_version_low : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
