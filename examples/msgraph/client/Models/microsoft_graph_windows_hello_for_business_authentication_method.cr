require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsHelloForBusinessAuthenticationMethod < AuthenticationMethod
  include Serde::Auto

  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property device : Device?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "keyStrength")]
  property key_strength : AuthenticationMethodKeyStrength?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
