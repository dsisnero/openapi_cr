require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPlannerTask < Entity
  include Serde::Auto

  @[JSON::Field(key: "activeChecklistItemCount")]
  property active_checklist_item_count : Int32?
  @[JSON::Field(key: "appliedCategories")]
  property applied_categories : PlannerAppliedCategories?
  @[JSON::Field(key: "assignedToTaskBoardFormat")]
  property assigned_to_task_board_format : PlannerAssignedToTaskBoardTaskFormat?
  @[JSON::Field(key: "assigneePriority")]
  property assignee_priority : String?
  property assignments : PlannerAssignments?
  @[JSON::Field(key: "bucketId")]
  property bucket_id : String?
  @[JSON::Field(key: "bucketTaskBoardFormat")]
  property bucket_task_board_format : PlannerBucketTaskBoardTaskFormat?
  @[JSON::Field(key: "checklistItemCount")]
  property checklist_item_count : Int32?
  @[JSON::Field(key: "completedBy")]
  property completed_by : IdentitySet?
  @[JSON::Field(key: "completedDateTime")]
  property completed_date_time : String?
  @[JSON::Field(key: "conversationThreadId")]
  property conversation_thread_id : String?
  @[JSON::Field(key: "createdBy")]
  property created_by : IdentitySet?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property details : PlannerTaskDetails?
  @[JSON::Field(key: "dueDateTime")]
  property due_date_time : String?
  @[JSON::Field(key: "hasDescription")]
  property has_description : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "orderHint")]
  property order_hint : String?
  @[JSON::Field(key: "percentComplete")]
  property percent_complete : Int32?
  @[JSON::Field(key: "planId")]
  property plan_id : String?
  @[JSON::Field(key: "previewType")]
  property preview_type : PlannerPreviewType?
  property priority : Int32?
  @[JSON::Field(key: "progressTaskBoardFormat")]
  property progress_task_board_format : PlannerProgressTaskBoardTaskFormat?
  @[JSON::Field(key: "referenceCount")]
  property reference_count : Int32?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
  property title : String?
end
