require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessReviewStage < Entity
  include Serde::Auto

  property decisions : Array(JSON::Any)?
  @[JSON::Field(key: "endDateTime")]
  property end_date_time : String?
  @[JSON::Field(key: "fallbackReviewers")]
  property fallback_reviewers : AccessReviewReviewerScope?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property reviewers : AccessReviewReviewerScope?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
  property status : String?
end
