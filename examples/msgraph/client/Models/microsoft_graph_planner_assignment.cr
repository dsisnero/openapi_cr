require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPlannerAssignment
  include Serde::Auto

  @[JSON::Field(key: "assignedBy")]
  property assigned_by : IdentitySet?
  @[JSON::Field(key: "assignedDateTime")]
  property assigned_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "orderHint")]
  property order_hint : String?
end
