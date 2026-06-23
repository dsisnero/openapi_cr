require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCrossTenantAccessPolicyTargetConfiguration
  include Serde::Auto

  @[JSON::Field(key: "accessType")]
  property access_type : CrossTenantAccessPolicyTargetConfigurationAccessType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property targets : CrossTenantAccessPolicyTarget?
end
