require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDelegatedAdminRelationshipCustomerParticipant
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "tenantId")]
  property tenant_id : String?
end
