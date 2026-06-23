require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUnifiedRoleManagementPolicyAssignment < Entity
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property policy : UnifiedRoleManagementPolicy?
  @[JSON::Field(key: "policyId")]
  property policy_id : String?
  @[JSON::Field(key: "roleDefinitionId")]
  property role_definition_id : String?
  @[JSON::Field(key: "scopeId")]
  property scope_id : String?
  @[JSON::Field(key: "scopeType")]
  property scope_type : String?
end
