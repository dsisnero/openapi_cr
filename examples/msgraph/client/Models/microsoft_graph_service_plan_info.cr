require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphServicePlanInfo
  include Serde::Auto

  @[JSON::Field(key: "appliesTo")]
  property applies_to : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "provisioningStatus")]
  property provisioning_status : String?
  @[JSON::Field(key: "servicePlanId")]
  property service_plan_id : String?
  @[JSON::Field(key: "servicePlanName")]
  property service_plan_name : String?
end
