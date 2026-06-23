require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUnifiedRoleAssignment < Entity
  include Serde::Auto

  @[JSON::Field(key: "appScope")]
  property app_scope : AppScope?
  @[JSON::Field(key: "appScopeId")]
  property app_scope_id : String?
  property condition : String?
  @[JSON::Field(key: "directoryScope")]
  property directory_scope : DirectoryObject?
  @[JSON::Field(key: "directoryScopeId")]
  property directory_scope_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property principal : DirectoryObject?
  @[JSON::Field(key: "principalId")]
  property principal_id : String?
  @[JSON::Field(key: "roleDefinition")]
  property role_definition : UnifiedRoleDefinition?
  @[JSON::Field(key: "roleDefinitionId")]
  property role_definition_id : String?
end
