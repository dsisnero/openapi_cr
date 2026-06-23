require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessPackageAutomaticRequestSettings
  include Serde::Auto

  @[JSON::Field(key: "gracePeriodBeforeAccessRemoval")]
  property grace_period_before_access_removal : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "removeAccessWhenTargetLeavesAllowedTargets")]
  property remove_access_when_target_leaves_allowed_targets : Bool?
  @[JSON::Field(key: "requestAccessForAllowedTargets")]
  property request_access_for_allowed_targets : Bool?
end
