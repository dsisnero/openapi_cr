require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCrossTenantAccessPolicy < PolicyBase
  include Serde::Auto

  @[JSON::Field(key: "allowedCloudEndpoints")]
  property allowed_cloud_endpoints : Array(String)?
  property default : CrossTenantAccessPolicyConfigurationDefault?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property partners : Array(JSON::Any)?
end
