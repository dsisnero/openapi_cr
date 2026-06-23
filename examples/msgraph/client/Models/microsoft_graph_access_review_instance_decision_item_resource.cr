require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessReviewInstanceDecisionItemResource
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.accessReviewInstanceDecisionItemAccessPackageAssignmentPolicyResource: microsoft.graph.accessReviewInstanceDecisionItemAccessPackageAssignmentPolicyResource, #microsoft.graph.accessReviewInstanceDecisionItemAzureRoleResource: microsoft.graph.accessReviewInstanceDecisionItemAzureRoleResource, #microsoft.graph.accessReviewInstanceDecisionItemServicePrincipalResource: microsoft.graph.accessReviewInstanceDecisionItemServicePrincipalResource}

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property type : String?
end
