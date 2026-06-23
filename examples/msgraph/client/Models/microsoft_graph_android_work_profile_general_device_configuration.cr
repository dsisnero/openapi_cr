require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAndroidWorkProfileGeneralDeviceConfiguration < DeviceConfiguration
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "passwordBlockFingerprintUnlock")]
  property password_block_fingerprint_unlock : Bool?
  @[JSON::Field(key: "passwordBlockTrustAgents")]
  property password_block_trust_agents : Bool?
  @[JSON::Field(key: "passwordExpirationDays")]
  property password_expiration_days : Int32?
  @[JSON::Field(key: "passwordMinimumLength")]
  property password_minimum_length : Int32?
  @[JSON::Field(key: "passwordMinutesOfInactivityBeforeScreenTimeout")]
  property password_minutes_of_inactivity_before_screen_timeout : Int32?
  @[JSON::Field(key: "passwordPreviousPasswordBlockCount")]
  property password_previous_password_block_count : Int32?
  @[JSON::Field(key: "passwordRequiredType")]
  property password_required_type : AndroidWorkProfileRequiredPasswordType?
  @[JSON::Field(key: "passwordSignInFailureCountBeforeFactoryReset")]
  property password_sign_in_failure_count_before_factory_reset : Int32?
  @[JSON::Field(key: "securityRequireVerifyApps")]
  property security_require_verify_apps : Bool?
  @[JSON::Field(key: "workProfileBlockAddingAccounts")]
  property work_profile_block_adding_accounts : Bool?
  @[JSON::Field(key: "workProfileBlockCamera")]
  property work_profile_block_camera : Bool?
  @[JSON::Field(key: "workProfileBlockCrossProfileCallerId")]
  property work_profile_block_cross_profile_caller_id : Bool?
  @[JSON::Field(key: "workProfileBlockCrossProfileContactsSearch")]
  property work_profile_block_cross_profile_contacts_search : Bool?
  @[JSON::Field(key: "workProfileBlockCrossProfileCopyPaste")]
  property work_profile_block_cross_profile_copy_paste : Bool?
  @[JSON::Field(key: "workProfileBlockNotificationsWhileDeviceLocked")]
  property work_profile_block_notifications_while_device_locked : Bool?
  @[JSON::Field(key: "workProfileBlockScreenCapture")]
  property work_profile_block_screen_capture : Bool?
  @[JSON::Field(key: "workProfileBluetoothEnableContactSharing")]
  property work_profile_bluetooth_enable_contact_sharing : Bool?
  @[JSON::Field(key: "workProfileDataSharingType")]
  property work_profile_data_sharing_type : AndroidWorkProfileCrossProfileDataSharingType?
  @[JSON::Field(key: "workProfileDefaultAppPermissionPolicy")]
  property work_profile_default_app_permission_policy : AndroidWorkProfileDefaultAppPermissionPolicyType?
  @[JSON::Field(key: "workProfilePasswordBlockFingerprintUnlock")]
  property work_profile_password_block_fingerprint_unlock : Bool?
  @[JSON::Field(key: "workProfilePasswordBlockTrustAgents")]
  property work_profile_password_block_trust_agents : Bool?
  @[JSON::Field(key: "workProfilePasswordExpirationDays")]
  property work_profile_password_expiration_days : Int32?
  @[JSON::Field(key: "workProfilePasswordMinLetterCharacters")]
  property work_profile_password_min_letter_characters : Int32?
  @[JSON::Field(key: "workProfilePasswordMinLowerCaseCharacters")]
  property work_profile_password_min_lower_case_characters : Int32?
  @[JSON::Field(key: "workProfilePasswordMinNonLetterCharacters")]
  property work_profile_password_min_non_letter_characters : Int32?
  @[JSON::Field(key: "workProfilePasswordMinNumericCharacters")]
  property work_profile_password_min_numeric_characters : Int32?
  @[JSON::Field(key: "workProfilePasswordMinSymbolCharacters")]
  property work_profile_password_min_symbol_characters : Int32?
  @[JSON::Field(key: "workProfilePasswordMinUpperCaseCharacters")]
  property work_profile_password_min_upper_case_characters : Int32?
  @[JSON::Field(key: "workProfilePasswordMinimumLength")]
  property work_profile_password_minimum_length : Int32?
  @[JSON::Field(key: "workProfilePasswordMinutesOfInactivityBeforeScreenTimeout")]
  property work_profile_password_minutes_of_inactivity_before_screen_timeout : Int32?
  @[JSON::Field(key: "workProfilePasswordPreviousPasswordBlockCount")]
  property work_profile_password_previous_password_block_count : Int32?
  @[JSON::Field(key: "workProfilePasswordRequiredType")]
  property work_profile_password_required_type : AndroidWorkProfileRequiredPasswordType?
  @[JSON::Field(key: "workProfilePasswordSignInFailureCountBeforeFactoryReset")]
  property work_profile_password_sign_in_failure_count_before_factory_reset : Int32?
  @[JSON::Field(key: "workProfileRequirePassword")]
  property work_profile_require_password : Bool?
end
