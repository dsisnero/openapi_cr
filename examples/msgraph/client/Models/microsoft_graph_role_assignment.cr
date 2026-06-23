require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRoleAssignment < Entity
  include Serde::Auto

  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "resourceScopes")]
  property resource_scopes : Array(String)?
  @[JSON::Field(key: "roleDefinition")]
  property role_definition : RoleDefinition?
end
