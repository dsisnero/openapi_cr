require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityResource
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property resource : String?
  @[JSON::Field(key: "resourceType")]
  property resource_type : SecurityResourceType?
end
