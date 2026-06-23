require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessReviewInstance < Entity
  include Serde::Auto

  @[JSON::Field(key: "contactedReviewers")]
  property contacted_reviewers : Array(JSON::Any)?
  property decisions : Array(JSON::Any)?
  @[JSON::Field(key: "endDateTime")]
  property end_date_time : String?
  @[JSON::Field(key: "fallbackReviewers")]
  property fallback_reviewers : AccessReviewReviewerScope?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property reviewers : AccessReviewReviewerScope?
  property scope : AccessReviewScope?
  property stages : Array(JSON::Any)?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
  property status : String?
end
