require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSharedPCAccountManagerPolicy
  include Serde::Auto

  @[JSON::Field(key: "accountDeletionPolicy")]
  property account_deletion_policy : SharedPCAccountDeletionPolicyType?
  @[JSON::Field(key: "cacheAccountsAboveDiskFreePercentage")]
  property cache_accounts_above_disk_free_percentage : Int32?
  @[JSON::Field(key: "inactiveThresholdDays")]
  property inactive_threshold_days : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "removeAccountsBelowDiskFreePercentage")]
  property remove_accounts_below_disk_free_percentage : Int32?
end
