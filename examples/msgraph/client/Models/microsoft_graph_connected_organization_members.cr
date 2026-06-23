require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConnectedOrganizationMembers < SubjectSet
  include Serde::Auto

  @[JSON::Field(key: "connectedOrganizationId")]
  property connected_organization_id : String?
  property description : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
