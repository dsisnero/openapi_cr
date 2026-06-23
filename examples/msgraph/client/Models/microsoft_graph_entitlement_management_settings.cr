require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEntitlementManagementSettings < Entity
  include Serde::Auto

  @[JSON::Field(key: "durationUntilExternalUserDeletedAfterBlocked")]
  property duration_until_external_user_deleted_after_blocked : String?
  @[JSON::Field(key: "externalUserLifecycleAction")]
  property external_user_lifecycle_action : AccessPackageExternalUserLifecycleAction?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
