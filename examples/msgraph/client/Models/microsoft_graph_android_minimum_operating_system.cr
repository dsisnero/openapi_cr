require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAndroidMinimumOperatingSystem
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property v10_0 : Bool?
  property v11_0 : Bool?
  property v4_0 : Bool?
  property v4_0_3 : Bool?
  property v4_1 : Bool?
  property v4_2 : Bool?
  property v4_3 : Bool?
  property v4_4 : Bool?
  property v5_0 : Bool?
  property v5_1 : Bool?
  property v6_0 : Bool?
  property v7_0 : Bool?
  property v7_1 : Bool?
  property v8_0 : Bool?
  property v8_1 : Bool?
  property v9_0 : Bool?
end
