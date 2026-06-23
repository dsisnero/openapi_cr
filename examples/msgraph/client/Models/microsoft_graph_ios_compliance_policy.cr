require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosCompliancePolicy < DeviceCompliancePolicy
  include Serde::Auto

  @[JSON::Field(key: "deviceThreatProtectionEnabled")]
  property device_threat_protection_enabled : Bool?
  @[JSON::Field(key: "deviceThreatProtectionRequiredSecurityLevel")]
  property device_threat_protection_required_security_level : DeviceThreatProtectionLevel?
  @[JSON::Field(key: "managedEmailProfileRequired")]
  property managed_email_profile_required : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "osMaximumVersion")]
  property os_maximum_version : String?
  @[JSON::Field(key: "osMinimumVersion")]
  property os_minimum_version : String?
  @[JSON::Field(key: "passcodeBlockSimple")]
  property passcode_block_simple : Bool?
  @[JSON::Field(key: "passcodeExpirationDays")]
  property passcode_expiration_days : Int32?
  @[JSON::Field(key: "passcodeMinimumCharacterSetCount")]
  property passcode_minimum_character_set_count : Int32?
  @[JSON::Field(key: "passcodeMinimumLength")]
  property passcode_minimum_length : Int32?
  @[JSON::Field(key: "passcodeMinutesOfInactivityBeforeLock")]
  property passcode_minutes_of_inactivity_before_lock : Int32?
  @[JSON::Field(key: "passcodePreviousPasscodeBlockCount")]
  property passcode_previous_passcode_block_count : Int32?
  @[JSON::Field(key: "passcodeRequired")]
  property passcode_required : Bool?
  @[JSON::Field(key: "passcodeRequiredType")]
  property passcode_required_type : RequiredPasswordType?
  @[JSON::Field(key: "securityBlockJailbrokenDevices")]
  property security_block_jailbroken_devices : Bool?
end
