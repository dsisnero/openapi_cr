require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDelegatedAdminCustomer < Entity
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "serviceManagementDetails")]
  property service_management_details : Array(JSON::Any)?
  @[JSON::Field(key: "tenantId")]
  property tenant_id : String?
end
