require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindows81GeneralConfiguration < DeviceConfiguration
  include Serde::Auto

  @[JSON::Field(key: "accountsBlockAddingNonMicrosoftAccountEmail")]
  property accounts_block_adding_non_microsoft_account_email : Bool?
  @[JSON::Field(key: "applyOnlyToWindows81")]
  property apply_only_to_windows81 : Bool?
  @[JSON::Field(key: "browserBlockAutofill")]
  property browser_block_autofill : Bool?
  @[JSON::Field(key: "browserBlockAutomaticDetectionOfIntranetSites")]
  property browser_block_automatic_detection_of_intranet_sites : Bool?
  @[JSON::Field(key: "browserBlockEnterpriseModeAccess")]
  property browser_block_enterprise_mode_access : Bool?
  @[JSON::Field(key: "browserBlockJavaScript")]
  property browser_block_java_script : Bool?
  @[JSON::Field(key: "browserBlockPlugins")]
  property browser_block_plugins : Bool?
  @[JSON::Field(key: "browserBlockPopups")]
  property browser_block_popups : Bool?
  @[JSON::Field(key: "browserBlockSendingDoNotTrackHeader")]
  property browser_block_sending_do_not_track_header : Bool?
  @[JSON::Field(key: "browserBlockSingleWordEntryOnIntranetSites")]
  property browser_block_single_word_entry_on_intranet_sites : Bool?
  @[JSON::Field(key: "browserEnterpriseModeSiteListLocation")]
  property browser_enterprise_mode_site_list_location : String?
  @[JSON::Field(key: "browserInternetSecurityLevel")]
  property browser_internet_security_level : InternetSiteSecurityLevel?
  @[JSON::Field(key: "browserIntranetSecurityLevel")]
  property browser_intranet_security_level : SiteSecurityLevel?
  @[JSON::Field(key: "browserLoggingReportLocation")]
  property browser_logging_report_location : String?
  @[JSON::Field(key: "browserRequireFirewall")]
  property browser_require_firewall : Bool?
  @[JSON::Field(key: "browserRequireFraudWarning")]
  property browser_require_fraud_warning : Bool?
  @[JSON::Field(key: "browserRequireHighSecurityForRestrictedSites")]
  property browser_require_high_security_for_restricted_sites : Bool?
  @[JSON::Field(key: "browserRequireSmartScreen")]
  property browser_require_smart_screen : Bool?
  @[JSON::Field(key: "browserTrustedSitesSecurityLevel")]
  property browser_trusted_sites_security_level : SiteSecurityLevel?
  @[JSON::Field(key: "cellularBlockDataRoaming")]
  property cellular_block_data_roaming : Bool?
  @[JSON::Field(key: "diagnosticsBlockDataSubmission")]
  property diagnostics_block_data_submission : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "passwordBlockPicturePasswordAndPin")]
  property password_block_picture_password_and_pin : Bool?
  @[JSON::Field(key: "passwordExpirationDays")]
  property password_expiration_days : Int32?
  @[JSON::Field(key: "passwordMinimumCharacterSetCount")]
  property password_minimum_character_set_count : Int32?
  @[JSON::Field(key: "passwordMinimumLength")]
  property password_minimum_length : Int32?
  @[JSON::Field(key: "passwordMinutesOfInactivityBeforeScreenTimeout")]
  property password_minutes_of_inactivity_before_screen_timeout : Int32?
  @[JSON::Field(key: "passwordPreviousPasswordBlockCount")]
  property password_previous_password_block_count : Int32?
  @[JSON::Field(key: "passwordRequiredType")]
  property password_required_type : RequiredPasswordType?
  @[JSON::Field(key: "passwordSignInFailureCountBeforeFactoryReset")]
  property password_sign_in_failure_count_before_factory_reset : Int32?
  @[JSON::Field(key: "storageRequireDeviceEncryption")]
  property storage_require_device_encryption : Bool?
  @[JSON::Field(key: "updatesRequireAutomaticUpdates")]
  property updates_require_automatic_updates : Bool?
  @[JSON::Field(key: "userAccountControlSettings")]
  property user_account_control_settings : WindowsUserAccountControlSettings?
  @[JSON::Field(key: "workFoldersUrl")]
  property work_folders_url : String?
end
