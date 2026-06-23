require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUnifiedApprovalStage
  include Serde::Auto

  @[JSON::Field(key: "approvalStageTimeOutInDays")]
  property approval_stage_time_out_in_days : Int32?
  @[JSON::Field(key: "escalationApprovers")]
  property escalation_approvers : SubjectSet?
  @[JSON::Field(key: "escalationTimeInMinutes")]
  property escalation_time_in_minutes : Int32?
  @[JSON::Field(key: "isApproverJustificationRequired")]
  property is_approver_justification_required : Bool?
  @[JSON::Field(key: "isEscalationEnabled")]
  property is_escalation_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "primaryApprovers")]
  property primary_approvers : SubjectSet?
end
