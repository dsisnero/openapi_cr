require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMacOSMinimumOperatingSystem
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property v10_10 : Bool?
  property v10_11 : Bool?
  property v10_12 : Bool?
  property v10_13 : Bool?
  property v10_14 : Bool?
  property v10_15 : Bool?
  property v10_7 : Bool?
  property v10_8 : Bool?
  property v10_9 : Bool?
  property v11_0 : Bool?
  property v12_0 : Bool?
  property v13_0 : Bool?
end
