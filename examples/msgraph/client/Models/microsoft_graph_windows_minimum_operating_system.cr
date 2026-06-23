require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsMinimumOperatingSystem
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property v10_0 : Bool?
  property v8_0 : Bool?
  property v8_1 : Bool?
end
