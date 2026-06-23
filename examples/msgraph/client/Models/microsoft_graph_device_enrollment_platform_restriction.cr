require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceEnrollmentPlatformRestriction
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "osMaximumVersion")]
  property os_maximum_version : String?
  @[JSON::Field(key: "osMinimumVersion")]
  property os_minimum_version : String?
  @[JSON::Field(key: "personalDeviceEnrollmentBlocked")]
  property personal_device_enrollment_blocked : Bool?
  @[JSON::Field(key: "platformBlocked")]
  property platform_blocked : Bool?
end
