require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessReviewScheduleDefinition < Entity
  include Serde::Auto

  @[JSON::Field(key: "additionalNotificationRecipients")]
  property additional_notification_recipients : AccessReviewNotificationRecipientItem?
  @[JSON::Field(key: "createdBy")]
  property created_by : UserIdentity?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "descriptionForAdmins")]
  property description_for_admins : String?
  @[JSON::Field(key: "descriptionForReviewers")]
  property description_for_reviewers : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "fallbackReviewers")]
  property fallback_reviewers : AccessReviewReviewerScope?
  @[JSON::Field(key: "instanceEnumerationScope")]
  property instance_enumeration_scope : AccessReviewScope?
  property instances : Array(JSON::Any)?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property reviewers : AccessReviewReviewerScope?
  property scope : AccessReviewScope?
  property settings : AccessReviewScheduleSettings?
  @[JSON::Field(key: "stageSettings")]
  property stage_settings : AccessReviewStageSettings?
  property status : String?
end
