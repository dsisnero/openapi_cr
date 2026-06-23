require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUnifiedRoleManagementPolicyRuleTarget
  include Serde::Auto

  property caller : String?
  @[JSON::Field(key: "enforcedSettings")]
  property enforced_settings : Array(String)?
  @[JSON::Field(key: "inheritableSettings")]
  property inheritable_settings : Array(String)?
  property level : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property operations : UnifiedRoleManagementPolicyRuleTargetOperations?
  @[JSON::Field(key: "targetObjects")]
  property target_objects : Array(JSON::Any)?
end
