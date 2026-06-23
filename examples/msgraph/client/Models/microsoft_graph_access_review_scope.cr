require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessReviewScope
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.accessReviewInactiveUsersQueryScope: microsoft.graph.accessReviewInactiveUsersQueryScope, #microsoft.graph.accessReviewQueryScope: microsoft.graph.accessReviewQueryScope, #microsoft.graph.principalResourceMembershipsScope: microsoft.graph.principalResourceMembershipsScope}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
