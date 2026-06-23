require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTemporaryAccessPassAuthenticationMethod < AuthenticationMethod
  include Serde::Auto

  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "isUsable")]
  property is_usable : Bool?
  @[JSON::Field(key: "isUsableOnce")]
  property is_usable_once : Bool?
  @[JSON::Field(key: "lifetimeInMinutes")]
  property lifetime_in_minutes : Int32?
  @[JSON::Field(key: "methodUsabilityReason")]
  property method_usability_reason : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
  @[JSON::Field(key: "temporaryAccessPass")]
  property temporary_access_pass : String?
end
