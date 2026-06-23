require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChecklistItem < Entity
  include Serde::Auto

  @[JSON::Field(key: "checkedDateTime")]
  property checked_date_time : String?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "isChecked")]
  property is_checked : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
