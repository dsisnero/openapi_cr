require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSharedPCConfiguration < DeviceConfiguration
  include Serde::Auto

  @[JSON::Field(key: "accountManagerPolicy")]
  property account_manager_policy : SharedPCAccountManagerPolicy?
  @[JSON::Field(key: "allowLocalStorage")]
  property allow_local_storage : Bool?
  @[JSON::Field(key: "allowedAccounts")]
  property allowed_accounts : SharedPCAllowedAccountType?
  @[JSON::Field(key: "disableAccountManager")]
  property disable_account_manager : Bool?
  @[JSON::Field(key: "disableEduPolicies")]
  property disable_edu_policies : Bool?
  @[JSON::Field(key: "disablePowerPolicies")]
  property disable_power_policies : Bool?
  @[JSON::Field(key: "disableSignInOnResume")]
  property disable_sign_in_on_resume : Bool?
  property enabled : Bool?
  @[JSON::Field(key: "idleTimeBeforeSleepInSeconds")]
  property idle_time_before_sleep_in_seconds : Int32?
  @[JSON::Field(key: "kioskAppDisplayName")]
  property kiosk_app_display_name : String?
  @[JSON::Field(key: "kioskAppUserModelId")]
  property kiosk_app_user_model_id : String?
  @[JSON::Field(key: "maintenanceStartTime")]
  property maintenance_start_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
