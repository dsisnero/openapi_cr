require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessReviewInstanceDecisionItemAccessPackageAssignmentPolicyResource < AccessReviewInstanceDecisionItemResource
  include Serde::Auto

  @[JSON::Field(key: "accessPackageDisplayName")]
  property access_package_display_name : String?
  @[JSON::Field(key: "accessPackageId")]
  property access_package_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
