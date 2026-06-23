require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMicrosoftAuthenticatorAuthenticationMethod < AuthenticationMethod
  include Serde::Auto

  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property device : Device?
  @[JSON::Field(key: "deviceTag")]
  property device_tag : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "phoneAppVersion")]
  property phone_app_version : String?
end
