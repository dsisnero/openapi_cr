require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAndroidWorkProfileCompliancePolicy < DeviceCompliancePolicy
  include Serde::Auto

  @[JSON::Field(key: "deviceThreatProtectionEnabled")]
  property device_threat_protection_enabled : Bool?
  @[JSON::Field(key: "deviceThreatProtectionRequiredSecurityLevel")]
  property device_threat_protection_required_security_level : DeviceThreatProtectionLevel?
  @[JSON::Field(key: "minAndroidSecurityPatchLevel")]
  property min_android_security_patch_level : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "osMaximumVersion")]
  property os_maximum_version : String?
  @[JSON::Field(key: "osMinimumVersion")]
  property os_minimum_version : String?
  @[JSON::Field(key: "passwordExpirationDays")]
  property password_expiration_days : Int32?
  @[JSON::Field(key: "passwordMinimumLength")]
  property password_minimum_length : Int32?
  @[JSON::Field(key: "passwordMinutesOfInactivityBeforeLock")]
  property password_minutes_of_inactivity_before_lock : Int32?
  @[JSON::Field(key: "passwordPreviousPasswordBlockCount")]
  property password_previous_password_block_count : Int32?
  @[JSON::Field(key: "passwordRequired")]
  property password_required : Bool?
  @[JSON::Field(key: "passwordRequiredType")]
  property password_required_type : AndroidRequiredPasswordType?
  @[JSON::Field(key: "securityBlockJailbrokenDevices")]
  property security_block_jailbroken_devices : Bool?
  @[JSON::Field(key: "securityDisableUsbDebugging")]
  property security_disable_usb_debugging : Bool?
  @[JSON::Field(key: "securityPreventInstallAppsFromUnknownSources")]
  property security_prevent_install_apps_from_unknown_sources : Bool?
  @[JSON::Field(key: "securityRequireCompanyPortalAppIntegrity")]
  property security_require_company_portal_app_integrity : Bool?
  @[JSON::Field(key: "securityRequireGooglePlayServices")]
  property security_require_google_play_services : Bool?
  @[JSON::Field(key: "securityRequireSafetyNetAttestationBasicIntegrity")]
  property security_require_safety_net_attestation_basic_integrity : Bool?
  @[JSON::Field(key: "securityRequireSafetyNetAttestationCertifiedDevice")]
  property security_require_safety_net_attestation_certified_device : Bool?
  @[JSON::Field(key: "securityRequireUpToDateSecurityProviders")]
  property security_require_up_to_date_security_providers : Bool?
  @[JSON::Field(key: "securityRequireVerifyApps")]
  property security_require_verify_apps : Bool?
  @[JSON::Field(key: "storageRequireEncryption")]
  property storage_require_encryption : Bool?
end
