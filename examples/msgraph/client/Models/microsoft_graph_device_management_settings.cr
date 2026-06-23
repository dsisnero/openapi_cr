require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceManagementSettings
  include Serde::Auto

  @[JSON::Field(key: "deviceComplianceCheckinThresholdDays")]
  property device_compliance_checkin_threshold_days : Int32?
  @[JSON::Field(key: "isScheduledActionEnabled")]
  property is_scheduled_action_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "secureByDefault")]
  property secure_by_default : Bool?
end
