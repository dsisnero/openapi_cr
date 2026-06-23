require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsInformationProtectionNetworkLearningSummary < Entity
  include Serde::Auto

  @[JSON::Field(key: "deviceCount")]
  property device_count : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property url : String?
end
