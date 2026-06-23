require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEnrollmentTroubleshootingEvent < DeviceManagementTroubleshootingEvent
  include Serde::Auto

  @[JSON::Field(key: "deviceId")]
  property device_id : String?
  @[JSON::Field(key: "enrollmentType")]
  property enrollment_type : DeviceEnrollmentType?
  @[JSON::Field(key: "failureCategory")]
  property failure_category : DeviceEnrollmentFailureReason?
  @[JSON::Field(key: "failureReason")]
  property failure_reason : String?
  @[JSON::Field(key: "managedDeviceIdentifier")]
  property managed_device_identifier : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "operatingSystem")]
  property operating_system : String?
  @[JSON::Field(key: "osVersion")]
  property os_version : String?
  @[JSON::Field(key: "userId")]
  property user_id : String?
end
