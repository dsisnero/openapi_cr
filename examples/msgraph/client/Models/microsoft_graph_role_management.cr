require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRoleManagement
  include Serde::Auto

  property directory : RbacApplication?
  @[JSON::Field(key: "entitlementManagement")]
  property entitlement_management : RbacApplication?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
