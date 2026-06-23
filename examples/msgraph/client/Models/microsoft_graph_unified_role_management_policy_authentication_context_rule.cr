require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUnifiedRoleManagementPolicyAuthenticationContextRule < UnifiedRoleManagementPolicyRule
  include Serde::Auto

  @[JSON::Field(key: "claimValue")]
  property claim_value : String?
  @[JSON::Field(key: "isEnabled")]
  property is_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
