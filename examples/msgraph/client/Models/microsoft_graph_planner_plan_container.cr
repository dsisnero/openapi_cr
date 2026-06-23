require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPlannerPlanContainer
  include Serde::Auto

  @[JSON::Field(key: "containerId")]
  property container_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property type : PlannerContainerType?
  property url : String?
end
