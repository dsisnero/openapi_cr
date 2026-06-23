require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsPhone81GeneralConfiguration < DeviceConfiguration
  include Serde::Auto

  @[JSON::Field(key: "applyOnlyToWindowsPhone81")]
  property apply_only_to_windows_phone81 : Bool?
  @[JSON::Field(key: "appsBlockCopyPaste")]
  property apps_block_copy_paste : Bool?
  @[JSON::Field(key: "bluetoothBlocked")]
  property bluetooth_blocked : Bool?
  @[JSON::Field(key: "cameraBlocked")]
  property camera_blocked : Bool?
  @[JSON::Field(key: "cellularBlockWifiTethering")]
  property cellular_block_wifi_tethering : Bool?
  @[JSON::Field(key: "compliantAppListType")]
  property compliant_app_list_type : AppListType?
  @[JSON::Field(key: "compliantAppsList")]
  property compliant_apps_list : AppListItem?
  @[JSON::Field(key: "diagnosticDataBlockSubmission")]
  property diagnostic_data_block_submission : Bool?
  @[JSON::Field(key: "emailBlockAddingAccounts")]
  property email_block_adding_accounts : Bool?
  @[JSON::Field(key: "locationServicesBlocked")]
  property location_services_blocked : Bool?
  @[JSON::Field(key: "microsoftAccountBlocked")]
  property microsoft_account_blocked : Bool?
  @[JSON::Field(key: "nfcBlocked")]
  property nfc_blocked : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "passwordBlockSimple")]
  property password_block_simple : Bool?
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
  @[JSON::Field(key: "passwordRequired")]
  property password_required : Bool?
  @[JSON::Field(key: "passwordRequiredType")]
  property password_required_type : RequiredPasswordType?
  @[JSON::Field(key: "passwordSignInFailureCountBeforeFactoryReset")]
  property password_sign_in_failure_count_before_factory_reset : Int32?
  @[JSON::Field(key: "screenCaptureBlocked")]
  property screen_capture_blocked : Bool?
  @[JSON::Field(key: "storageBlockRemovableStorage")]
  property storage_block_removable_storage : Bool?
  @[JSON::Field(key: "storageRequireEncryption")]
  property storage_require_encryption : Bool?
  @[JSON::Field(key: "webBrowserBlocked")]
  property web_browser_blocked : Bool?
  @[JSON::Field(key: "wifiBlockAutomaticConnectHotspots")]
  property wifi_block_automatic_connect_hotspots : Bool?
  @[JSON::Field(key: "wifiBlockHotspotReporting")]
  property wifi_block_hotspot_reporting : Bool?
  @[JSON::Field(key: "wifiBlocked")]
  property wifi_blocked : Bool?
  @[JSON::Field(key: "windowsStoreBlocked")]
  property windows_store_blocked : Bool?
end
