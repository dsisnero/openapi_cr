require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAndroidGeneralDeviceConfiguration < DeviceConfiguration
  include Serde::Auto

  @[JSON::Field(key: "appsBlockClipboardSharing")]
  property apps_block_clipboard_sharing : Bool?
  @[JSON::Field(key: "appsBlockCopyPaste")]
  property apps_block_copy_paste : Bool?
  @[JSON::Field(key: "appsBlockYouTube")]
  property apps_block_you_tube : Bool?
  @[JSON::Field(key: "appsHideList")]
  property apps_hide_list : AppListItem?
  @[JSON::Field(key: "appsInstallAllowList")]
  property apps_install_allow_list : AppListItem?
  @[JSON::Field(key: "appsLaunchBlockList")]
  property apps_launch_block_list : AppListItem?
  @[JSON::Field(key: "bluetoothBlocked")]
  property bluetooth_blocked : Bool?
  @[JSON::Field(key: "cameraBlocked")]
  property camera_blocked : Bool?
  @[JSON::Field(key: "cellularBlockDataRoaming")]
  property cellular_block_data_roaming : Bool?
  @[JSON::Field(key: "cellularBlockMessaging")]
  property cellular_block_messaging : Bool?
  @[JSON::Field(key: "cellularBlockVoiceRoaming")]
  property cellular_block_voice_roaming : Bool?
  @[JSON::Field(key: "cellularBlockWiFiTethering")]
  property cellular_block_wi_fi_tethering : Bool?
  @[JSON::Field(key: "compliantAppListType")]
  property compliant_app_list_type : AppListType?
  @[JSON::Field(key: "compliantAppsList")]
  property compliant_apps_list : AppListItem?
  @[JSON::Field(key: "deviceSharingAllowed")]
  property device_sharing_allowed : Bool?
  @[JSON::Field(key: "diagnosticDataBlockSubmission")]
  property diagnostic_data_block_submission : Bool?
  @[JSON::Field(key: "factoryResetBlocked")]
  property factory_reset_blocked : Bool?
  @[JSON::Field(key: "googleAccountBlockAutoSync")]
  property google_account_block_auto_sync : Bool?
  @[JSON::Field(key: "googlePlayStoreBlocked")]
  property google_play_store_blocked : Bool?
  @[JSON::Field(key: "kioskModeApps")]
  property kiosk_mode_apps : AppListItem?
  @[JSON::Field(key: "kioskModeBlockSleepButton")]
  property kiosk_mode_block_sleep_button : Bool?
  @[JSON::Field(key: "kioskModeBlockVolumeButtons")]
  property kiosk_mode_block_volume_buttons : Bool?
  @[JSON::Field(key: "locationServicesBlocked")]
  property location_services_blocked : Bool?
  @[JSON::Field(key: "nfcBlocked")]
  property nfc_blocked : Bool?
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
  @[JSON::Field(key: "passwordRequired")]
  property password_required : Bool?
  @[JSON::Field(key: "passwordRequiredType")]
  property password_required_type : AndroidRequiredPasswordType?
  @[JSON::Field(key: "passwordSignInFailureCountBeforeFactoryReset")]
  property password_sign_in_failure_count_before_factory_reset : Int32?
  @[JSON::Field(key: "powerOffBlocked")]
  property power_off_blocked : Bool?
  @[JSON::Field(key: "screenCaptureBlocked")]
  property screen_capture_blocked : Bool?
  @[JSON::Field(key: "securityRequireVerifyApps")]
  property security_require_verify_apps : Bool?
  @[JSON::Field(key: "storageBlockGoogleBackup")]
  property storage_block_google_backup : Bool?
  @[JSON::Field(key: "storageBlockRemovableStorage")]
  property storage_block_removable_storage : Bool?
  @[JSON::Field(key: "storageRequireDeviceEncryption")]
  property storage_require_device_encryption : Bool?
  @[JSON::Field(key: "storageRequireRemovableStorageEncryption")]
  property storage_require_removable_storage_encryption : Bool?
  @[JSON::Field(key: "voiceAssistantBlocked")]
  property voice_assistant_blocked : Bool?
  @[JSON::Field(key: "voiceDialingBlocked")]
  property voice_dialing_blocked : Bool?
  @[JSON::Field(key: "webBrowserBlockAutofill")]
  property web_browser_block_autofill : Bool?
  @[JSON::Field(key: "webBrowserBlockJavaScript")]
  property web_browser_block_java_script : Bool?
  @[JSON::Field(key: "webBrowserBlockPopups")]
  property web_browser_block_popups : Bool?
  @[JSON::Field(key: "webBrowserBlocked")]
  property web_browser_blocked : Bool?
  @[JSON::Field(key: "webBrowserCookieSettings")]
  property web_browser_cookie_settings : WebBrowserCookieSettings?
  @[JSON::Field(key: "wiFiBlocked")]
  property wi_fi_blocked : Bool?
end
