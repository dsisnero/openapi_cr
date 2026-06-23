require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCrossTenantAccessPolicyTarget
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property target : String?
  @[JSON::Field(key: "targetType")]
  property target_type : CrossTenantAccessPolicyTargetType?
end
