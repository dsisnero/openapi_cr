require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRoleDefinition < Entity
  include Serde::Auto

  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "isBuiltIn")]
  property is_built_in : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "roleAssignments")]
  property role_assignments : Array(JSON::Any)?
  @[JSON::Field(key: "rolePermissions")]
  property role_permissions : RolePermission?
end
