require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsInformationProtectionPolicy < WindowsInformationProtection
  include Serde::Auto

  @[JSON::Field(key: "daysWithoutContactBeforeUnenroll")]
  property days_without_contact_before_unenroll : Int32?
  @[JSON::Field(key: "mdmEnrollmentUrl")]
  property mdm_enrollment_url : String?
  @[JSON::Field(key: "minutesOfInactivityBeforeDeviceLock")]
  property minutes_of_inactivity_before_device_lock : Int32?
  @[JSON::Field(key: "numberOfPastPinsRemembered")]
  property number_of_past_pins_remembered : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "passwordMaximumAttemptCount")]
  property password_maximum_attempt_count : Int32?
  @[JSON::Field(key: "pinExpirationDays")]
  property pin_expiration_days : Int32?
  @[JSON::Field(key: "pinLowercaseLetters")]
  property pin_lowercase_letters : WindowsInformationProtectionPinCharacterRequirements?
  @[JSON::Field(key: "pinMinimumLength")]
  property pin_minimum_length : Int32?
  @[JSON::Field(key: "pinSpecialCharacters")]
  property pin_special_characters : WindowsInformationProtectionPinCharacterRequirements?
  @[JSON::Field(key: "pinUppercaseLetters")]
  property pin_uppercase_letters : WindowsInformationProtectionPinCharacterRequirements?
  @[JSON::Field(key: "revokeOnMdmHandoffDisabled")]
  property revoke_on_mdm_handoff_disabled : Bool?
  @[JSON::Field(key: "windowsHelloForBusinessBlocked")]
  property windows_hello_for_business_blocked : Bool?
end
