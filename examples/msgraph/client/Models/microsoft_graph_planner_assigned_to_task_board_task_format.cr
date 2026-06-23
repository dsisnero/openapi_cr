require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPlannerAssignedToTaskBoardTaskFormat < Entity
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "orderHintsByAssignee")]
  property order_hints_by_assignee : PlannerOrderHintsByAssignee?
  @[JSON::Field(key: "unassignedOrderHint")]
  property unassigned_order_hint : String?
end
