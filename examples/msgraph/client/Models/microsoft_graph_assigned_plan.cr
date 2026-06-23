require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAssignedPlan
  include Serde::Auto

  @[JSON::Field(key: "assignedDateTime")]
  property assigned_date_time : String?
  @[JSON::Field(key: "capabilityStatus")]
  property capability_status : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property service : String?
  @[JSON::Field(key: "servicePlanId")]
  property service_plan_id : String?
end
