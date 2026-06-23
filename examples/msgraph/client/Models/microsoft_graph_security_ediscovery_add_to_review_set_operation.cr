require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityEdiscoveryAddToReviewSetOperation < CaseOperation
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "reviewSet")]
  property review_set : EdiscoveryReviewSet?
  property search : EdiscoverySearch?
end
