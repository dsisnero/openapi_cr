require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUnifiedRoleManagementPolicyEnablementRule < UnifiedRoleManagementPolicyRule
  include Serde::Auto

  @[JSON::Field(key: "enabledRules")]
  property enabled_rules : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
