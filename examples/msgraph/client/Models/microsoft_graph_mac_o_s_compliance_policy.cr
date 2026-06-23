require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMacOSCompliancePolicy < DeviceCompliancePolicy
  include Serde::Auto

  @[JSON::Field(key: "deviceThreatProtectionEnabled")]
  property device_threat_protection_enabled : Bool?
  @[JSON::Field(key: "deviceThreatProtectionRequiredSecurityLevel")]
  property device_threat_protection_required_security_level : DeviceThreatProtectionLevel?
  @[JSON::Field(key: "firewallBlockAllIncoming")]
  property firewall_block_all_incoming : Bool?
  @[JSON::Field(key: "firewallEnableStealthMode")]
  property firewall_enable_stealth_mode : Bool?
  @[JSON::Field(key: "firewallEnabled")]
  property firewall_enabled : Bool?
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
  @[JSON::Field(key: "passwordRequiredType")]
  property password_required_type : RequiredPasswordType?
  @[JSON::Field(key: "storageRequireEncryption")]
  property storage_require_encryption : Bool?
  @[JSON::Field(key: "systemIntegrityProtectionEnabled")]
  property system_integrity_protection_enabled : Bool?
end
