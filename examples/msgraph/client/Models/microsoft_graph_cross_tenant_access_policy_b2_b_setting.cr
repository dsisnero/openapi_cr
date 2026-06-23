require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCrossTenantAccessPolicyB2BSetting
  include Serde::Auto

  property applications : CrossTenantAccessPolicyTargetConfiguration?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "usersAndGroups")]
  property users_and_groups : CrossTenantAccessPolicyTargetConfiguration?
end
