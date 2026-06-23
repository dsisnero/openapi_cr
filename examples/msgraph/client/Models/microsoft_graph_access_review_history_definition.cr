require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessReviewHistoryDefinition < Entity
  include Serde::Auto

  @[JSON::Field(key: "createdBy")]
  property created_by : UserIdentity?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property decisions : AccessReviewHistoryDecisionFilter?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property instances : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "reviewHistoryPeriodEndDateTime")]
  property review_history_period_end_date_time : String?
  @[JSON::Field(key: "reviewHistoryPeriodStartDateTime")]
  property review_history_period_start_date_time : String?
  @[JSON::Field(key: "scheduleSettings")]
  property schedule_settings : AccessReviewHistoryScheduleSettings?
  property scopes : Array(JSON::Any)?
  property status : AccessReviewHistoryStatus?
end
