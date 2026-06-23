require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPlannerPlan < Entity
  include Serde::Auto

  property buckets : Array(JSON::Any)?
  property container : PlannerPlanContainer?
  @[JSON::Field(key: "createdBy")]
  property created_by : IdentitySet?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property details : PlannerPlanDetails?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property owner : String?
  property tasks : Array(JSON::Any)?
  property title : String?
end
