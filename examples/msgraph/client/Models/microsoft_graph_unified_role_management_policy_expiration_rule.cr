require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUnifiedRoleManagementPolicyExpirationRule < UnifiedRoleManagementPolicyRule
  include Serde::Auto

  @[JSON::Field(key: "isExpirationRequired")]
  property is_expiration_required : Bool?
  @[JSON::Field(key: "maximumDuration")]
  property maximum_duration : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
