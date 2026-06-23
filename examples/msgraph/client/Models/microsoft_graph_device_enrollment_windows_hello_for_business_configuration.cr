require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceEnrollmentWindowsHelloForBusinessConfiguration < DeviceEnrollmentConfiguration
  include Serde::Auto

  @[JSON::Field(key: "enhancedBiometricsState")]
  property enhanced_biometrics_state : Enablement?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "pinExpirationInDays")]
  property pin_expiration_in_days : Int32?
  @[JSON::Field(key: "pinLowercaseCharactersUsage")]
  property pin_lowercase_characters_usage : WindowsHelloForBusinessPinUsage?
  @[JSON::Field(key: "pinMaximumLength")]
  property pin_maximum_length : Int32?
  @[JSON::Field(key: "pinMinimumLength")]
  property pin_minimum_length : Int32?
  @[JSON::Field(key: "pinPreviousBlockCount")]
  property pin_previous_block_count : Int32?
  @[JSON::Field(key: "pinSpecialCharactersUsage")]
  property pin_special_characters_usage : WindowsHelloForBusinessPinUsage?
  @[JSON::Field(key: "pinUppercaseCharactersUsage")]
  property pin_uppercase_characters_usage : WindowsHelloForBusinessPinUsage?
  @[JSON::Field(key: "remotePassportEnabled")]
  property remote_passport_enabled : Bool?
  @[JSON::Field(key: "securityDeviceRequired")]
  property security_device_required : Bool?
  property state : Enablement?
  @[JSON::Field(key: "unlockWithBiometricsEnabled")]
  property unlock_with_biometrics_enabled : Bool?
end
