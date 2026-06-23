require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDefaultUserRolePermissions
  include Serde::Auto

  @[JSON::Field(key: "allowedToCreateApps")]
  property allowed_to_create_apps : Bool?
  @[JSON::Field(key: "allowedToCreateSecurityGroups")]
  property allowed_to_create_security_groups : Bool?
  @[JSON::Field(key: "allowedToReadOtherUsers")]
  property allowed_to_read_other_users : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "permissionGrantPoliciesAssigned")]
  property permission_grant_policies_assigned : Array(String)?
end
