require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPlannerChecklistItem
  include Serde::Auto

  @[JSON::Field(key: "isChecked")]
  property is_checked : Bool?
  @[JSON::Field(key: "lastModifiedBy")]
  property last_modified_by : IdentitySet?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "orderHint")]
  property order_hint : String?
  property title : String?
end
