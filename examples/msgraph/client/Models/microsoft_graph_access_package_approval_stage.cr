require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessPackageApprovalStage
  include Serde::Auto

  @[JSON::Field(key: "durationBeforeAutomaticDenial")]
  property duration_before_automatic_denial : String?
  @[JSON::Field(key: "durationBeforeEscalation")]
  property duration_before_escalation : String?
  @[JSON::Field(key: "escalationApprovers")]
  property escalation_approvers : SubjectSet?
  @[JSON::Field(key: "fallbackEscalationApprovers")]
  property fallback_escalation_approvers : SubjectSet?
  @[JSON::Field(key: "fallbackPrimaryApprovers")]
  property fallback_primary_approvers : SubjectSet?
  @[JSON::Field(key: "isApproverJustificationRequired")]
  property is_approver_justification_required : Bool?
  @[JSON::Field(key: "isEscalationEnabled")]
  property is_escalation_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "primaryApprovers")]
  property primary_approvers : SubjectSet?
end
