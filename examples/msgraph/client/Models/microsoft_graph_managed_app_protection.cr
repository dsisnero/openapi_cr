require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedAppProtection < ManagedAppPolicy
  include Serde::Auto

  @[JSON::Field(key: "allowedDataStorageLocations")]
  property allowed_data_storage_locations : Array(JSON::Any)?
  @[JSON::Field(key: "allowedInboundDataTransferSources")]
  property allowed_inbound_data_transfer_sources : ManagedAppDataTransferLevel?
  @[JSON::Field(key: "allowedOutboundClipboardSharingLevel")]
  property allowed_outbound_clipboard_sharing_level : ManagedAppClipboardSharingLevel?
  @[JSON::Field(key: "allowedOutboundDataTransferDestinations")]
  property allowed_outbound_data_transfer_destinations : ManagedAppDataTransferLevel?
  @[JSON::Field(key: "contactSyncBlocked")]
  property contact_sync_blocked : Bool?
  @[JSON::Field(key: "dataBackupBlocked")]
  property data_backup_blocked : Bool?
  @[JSON::Field(key: "deviceComplianceRequired")]
  property device_compliance_required : Bool?
  @[JSON::Field(key: "disableAppPinIfDevicePinIsSet")]
  property disable_app_pin_if_device_pin_is_set : Bool?
  @[JSON::Field(key: "fingerprintBlocked")]
  property fingerprint_blocked : Bool?
  @[JSON::Field(key: "managedBrowser")]
  property managed_browser : ManagedBrowserType?
  @[JSON::Field(key: "managedBrowserToOpenLinksRequired")]
  property managed_browser_to_open_links_required : Bool?
  @[JSON::Field(key: "maximumPinRetries")]
  property maximum_pin_retries : Int32?
  @[JSON::Field(key: "minimumPinLength")]
  property minimum_pin_length : Int32?
  @[JSON::Field(key: "minimumRequiredAppVersion")]
  property minimum_required_app_version : String?
  @[JSON::Field(key: "minimumRequiredOsVersion")]
  property minimum_required_os_version : String?
  @[JSON::Field(key: "minimumWarningAppVersion")]
  property minimum_warning_app_version : String?
  @[JSON::Field(key: "minimumWarningOsVersion")]
  property minimum_warning_os_version : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "organizationalCredentialsRequired")]
  property organizational_credentials_required : Bool?
  @[JSON::Field(key: "periodBeforePinReset")]
  property period_before_pin_reset : String?
  @[JSON::Field(key: "periodOfflineBeforeAccessCheck")]
  property period_offline_before_access_check : String?
  @[JSON::Field(key: "periodOfflineBeforeWipeIsEnforced")]
  property period_offline_before_wipe_is_enforced : String?
  @[JSON::Field(key: "periodOnlineBeforeAccessCheck")]
  property period_online_before_access_check : String?
  @[JSON::Field(key: "pinCharacterSet")]
  property pin_character_set : ManagedAppPinCharacterSet?
  @[JSON::Field(key: "pinRequired")]
  property pin_required : Bool?
  @[JSON::Field(key: "printBlocked")]
  property print_blocked : Bool?
  @[JSON::Field(key: "saveAsBlocked")]
  property save_as_blocked : Bool?
  @[JSON::Field(key: "simplePinBlocked")]
  property simple_pin_blocked : Bool?
end
