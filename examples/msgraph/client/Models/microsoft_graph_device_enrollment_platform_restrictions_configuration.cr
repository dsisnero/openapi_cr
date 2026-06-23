require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceEnrollmentPlatformRestrictionsConfiguration < DeviceEnrollmentConfiguration
  include Serde::Auto

  @[JSON::Field(key: "androidRestriction")]
  property android_restriction : DeviceEnrollmentPlatformRestriction?
  @[JSON::Field(key: "iosRestriction")]
  property ios_restriction : DeviceEnrollmentPlatformRestriction?
  @[JSON::Field(key: "macOSRestriction")]
  property macos_restriction : DeviceEnrollmentPlatformRestriction?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "windowsMobileRestriction")]
  property windows_mobile_restriction : DeviceEnrollmentPlatformRestriction?
  @[JSON::Field(key: "windowsRestriction")]
  property windows_restriction : DeviceEnrollmentPlatformRestriction?
end
