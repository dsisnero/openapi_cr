require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTenantRelationship
  include Serde::Auto

  @[JSON::Field(key: "delegatedAdminCustomers")]
  property delegated_admin_customers : Array(JSON::Any)?
  @[JSON::Field(key: "delegatedAdminRelationships")]
  property delegated_admin_relationships : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
