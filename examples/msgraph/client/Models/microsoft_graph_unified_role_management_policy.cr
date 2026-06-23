require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUnifiedRoleManagementPolicy < Entity
  include Serde::Auto

  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "effectiveRules")]
  property effective_rules : Array(JSON::Any)?
  @[JSON::Field(key: "isOrganizationDefault")]
  property is_organization_default : Bool?
  @[JSON::Field(key: "lastModifiedBy")]
  property last_modified_by : Identity?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property rules : Array(JSON::Any)?
  @[JSON::Field(key: "scopeId")]
  property scope_id : String?
  @[JSON::Field(key: "scopeType")]
  property scope_type : String?
end
