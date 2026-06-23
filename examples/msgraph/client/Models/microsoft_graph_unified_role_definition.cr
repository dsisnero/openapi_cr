require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUnifiedRoleDefinition < Entity
  include Serde::Auto

  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "inheritsPermissionsFrom")]
  property inherits_permissions_from : Array(JSON::Any)?
  @[JSON::Field(key: "isBuiltIn")]
  property is_built_in : Bool?
  @[JSON::Field(key: "isEnabled")]
  property is_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "resourceScopes")]
  property resource_scopes : Array(String)?
  @[JSON::Field(key: "rolePermissions")]
  property role_permissions : Array(JSON::Any)?
  @[JSON::Field(key: "templateId")]
  property template_id : String?
  property version : String?
end
