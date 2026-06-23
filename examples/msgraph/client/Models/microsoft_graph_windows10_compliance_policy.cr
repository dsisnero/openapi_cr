require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindows10CompliancePolicy < DeviceCompliancePolicy
  include Serde::Auto

  @[JSON::Field(key: "bitLockerEnabled")]
  property bit_locker_enabled : Bool?
  @[JSON::Field(key: "codeIntegrityEnabled")]
  property code_integrity_enabled : Bool?
  @[JSON::Field(key: "earlyLaunchAntiMalwareDriverEnabled")]
  property early_launch_anti_malware_driver_enabled : Bool?
  @[JSON::Field(key: "mobileOsMaximumVersion")]
  property mobile_os_maximum_version : String?
  @[JSON::Field(key: "mobileOsMinimumVersion")]
  property mobile_os_minimum_version : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "osMaximumVersion")]
  property os_maximum_version : String?
  @[JSON::Field(key: "osMinimumVersion")]
  property os_minimum_version : String?
  @[JSON::Field(key: "passwordBlockSimple")]
  property password_block_simple : Bool?
  @[JSON::Field(key: "passwordExpirationDays")]
  property password_expiration_days : Int32?
  @[JSON::Field(key: "passwordMinimumCharacterSetCount")]
  property password_minimum_character_set_count : Int32?
  @[JSON::Field(key: "passwordMinimumLength")]
  property password_minimum_length : Int32?
  @[JSON::Field(key: "passwordMinutesOfInactivityBeforeLock")]
  property password_minutes_of_inactivity_before_lock : Int32?
  @[JSON::Field(key: "passwordPreviousPasswordBlockCount")]
  property password_previous_password_block_count : Int32?
  @[JSON::Field(key: "passwordRequired")]
  property password_required : Bool?
  @[JSON::Field(key: "passwordRequiredToUnlockFromIdle")]
  property password_required_to_unlock_from_idle : Bool?
  @[JSON::Field(key: "passwordRequiredType")]
  property password_required_type : RequiredPasswordType?
  @[JSON::Field(key: "requireHealthyDeviceReport")]
  property require_healthy_device_report : Bool?
  @[JSON::Field(key: "secureBootEnabled")]
  property secure_boot_enabled : Bool?
  @[JSON::Field(key: "storageRequireEncryption")]
  property storage_require_encryption : Bool?
end
