require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPlannerTaskDetails < Entity
  include Serde::Auto

  property checklist : PlannerChecklistItems?
  property description : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "previewType")]
  property preview_type : PlannerPreviewType?
  property references : PlannerExternalReferences?
end
