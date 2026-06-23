require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCrossCloudAzureActiveDirectoryTenant < IdentitySource
  include Serde::Auto

  @[JSON::Field(key: "cloudInstance")]
  property cloud_instance : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "tenantId")]
  property tenant_id : String?
end
