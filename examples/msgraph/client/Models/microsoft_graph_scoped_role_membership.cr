require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphScopedRoleMembership < Entity
  include Serde::Auto

  @[JSON::Field(key: "administrativeUnitId")]
  property administrative_unit_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "roleId")]
  property role_id : String?
  @[JSON::Field(key: "roleMemberInfo")]
  property role_member_info : Identity?
end
