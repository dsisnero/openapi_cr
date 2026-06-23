require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessReviewStageSettings
  include Serde::Auto

  @[JSON::Field(key: "decisionsThatWillMoveToNextStage")]
  property decisions_that_will_move_to_next_stage : Array(String)?
  @[JSON::Field(key: "dependsOn")]
  property depends_on : Array(String)?
  @[JSON::Field(key: "durationInDays")]
  property duration_in_days : Int32?
  @[JSON::Field(key: "fallbackReviewers")]
  property fallback_reviewers : AccessReviewReviewerScope?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "recommendationsEnabled")]
  property recommendations_enabled : Bool?
  property reviewers : AccessReviewReviewerScope?
  @[JSON::Field(key: "stageId")]
  property stage_id : String?
end
