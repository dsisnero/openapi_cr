require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMacOSGeneralDeviceConfiguration < DeviceConfiguration
  include Serde::Auto

  @[JSON::Field(key: "compliantAppListType")]
  property compliant_app_list_type : AppListType?
  @[JSON::Field(key: "compliantAppsList")]
  property compliant_apps_list : AppListItem?
  @[JSON::Field(key: "emailInDomainSuffixes")]
  property email_in_domain_suffixes : Array(String)?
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
  @[JSON::Field(key: "passwordMinutesOfInactivityBeforeLock")]
  property password_minutes_of_inactivity_before_lock : Int32?
  @[JSON::Field(key: "passwordMinutesOfInactivityBeforeScreenTimeout")]
  property password_minutes_of_inactivity_before_screen_timeout : Int32?
  @[JSON::Field(key: "passwordPreviousPasswordBlockCount")]
  property password_previous_password_block_count : Int32?
  @[JSON::Field(key: "passwordRequired")]
  property password_required : Bool?
  @[JSON::Field(key: "passwordRequiredType")]
  property password_required_type : RequiredPasswordType?
end
