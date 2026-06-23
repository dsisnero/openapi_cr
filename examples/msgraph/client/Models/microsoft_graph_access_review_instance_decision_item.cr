require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessReviewInstanceDecisionItem < Entity
  include Serde::Auto

  @[JSON::Field(key: "accessReviewId")]
  property access_review_id : String?
  @[JSON::Field(key: "appliedBy")]
  property applied_by : UserIdentity?
  @[JSON::Field(key: "appliedDateTime")]
  property applied_date_time : String?
  @[JSON::Field(key: "applyResult")]
  property apply_result : String?
  property decision : String?
  property justification : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property principal : Identity?
  @[JSON::Field(key: "principalLink")]
  property principal_link : String?
  property recommendation : String?
  property resource : AccessReviewInstanceDecisionItemResource?
  @[JSON::Field(key: "resourceLink")]
  property resource_link : String?
  @[JSON::Field(key: "reviewedBy")]
  property reviewed_by : UserIdentity?
  @[JSON::Field(key: "reviewedDateTime")]
  property reviewed_date_time : String?
end
