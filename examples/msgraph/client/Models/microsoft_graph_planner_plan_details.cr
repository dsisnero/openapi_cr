require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPlannerPlanDetails < Entity
  include Serde::Auto

  @[JSON::Field(key: "categoryDescriptions")]
  property category_descriptions : PlannerCategoryDescriptions?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "sharedWith")]
  property shared_with : PlannerUserIds?
end
