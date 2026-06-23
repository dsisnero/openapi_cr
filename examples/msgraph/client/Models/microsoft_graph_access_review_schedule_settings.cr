require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessReviewScheduleSettings
  include Serde::Auto

  @[JSON::Field(key: "applyActions")]
  property apply_actions : AccessReviewApplyAction?
  @[JSON::Field(key: "autoApplyDecisionsEnabled")]
  property auto_apply_decisions_enabled : Bool?
  @[JSON::Field(key: "decisionHistoriesForReviewersEnabled")]
  property decision_histories_for_reviewers_enabled : Bool?
  @[JSON::Field(key: "defaultDecision")]
  property default_decision : String?
  @[JSON::Field(key: "defaultDecisionEnabled")]
  property default_decision_enabled : Bool?
  @[JSON::Field(key: "instanceDurationInDays")]
  property instance_duration_in_days : Int32?
  @[JSON::Field(key: "justificationRequiredOnApproval")]
  property justification_required_on_approval : Bool?
  @[JSON::Field(key: "mailNotificationsEnabled")]
  property mail_notifications_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "recommendationsEnabled")]
  property recommendations_enabled : Bool?
  property recurrence : PatternedRecurrence?
  @[JSON::Field(key: "reminderNotificationsEnabled")]
  property reminder_notifications_enabled : Bool?
end
