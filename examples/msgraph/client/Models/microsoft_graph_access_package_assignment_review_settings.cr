require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessPackageAssignmentReviewSettings
  include Serde::Auto

  @[JSON::Field(key: "expirationBehavior")]
  property expiration_behavior : AccessReviewExpirationBehavior?
  @[JSON::Field(key: "fallbackReviewers")]
  property fallback_reviewers : SubjectSet?
  @[JSON::Field(key: "isEnabled")]
  property is_enabled : Bool?
  @[JSON::Field(key: "isRecommendationEnabled")]
  property is_recommendation_enabled : Bool?
  @[JSON::Field(key: "isReviewerJustificationRequired")]
  property is_reviewer_justification_required : Bool?
  @[JSON::Field(key: "isSelfReview")]
  property is_self_review : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "primaryReviewers")]
  property primary_reviewers : SubjectSet?
  property schedule : EntitlementManagementSchedule?
end
