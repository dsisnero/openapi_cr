require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrincipalResourceMembershipsScope < AccessReviewScope
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "principalScopes")]
  property principal_scopes : AccessReviewScope?
  @[JSON::Field(key: "resourceScopes")]
  property resource_scopes : AccessReviewScope?
end
