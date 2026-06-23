require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosMinimumOperatingSystem
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property v10_0 : Bool?
  property v11_0 : Bool?
  property v12_0 : Bool?
  property v13_0 : Bool?
  property v14_0 : Bool?
  property v15_0 : Bool?
  property v8_0 : Bool?
  property v9_0 : Bool?
end
