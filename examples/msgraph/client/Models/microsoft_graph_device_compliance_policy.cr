require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceCompliancePolicy < Entity
  include Serde::Auto

  property assignments : Array(JSON::Any)?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property description : String?
  @[JSON::Field(key: "deviceSettingStateSummaries")]
  property device_setting_state_summaries : Array(JSON::Any)?
  @[JSON::Field(key: "deviceStatusOverview")]
  property device_status_overview : DeviceComplianceDeviceOverview?
  @[JSON::Field(key: "deviceStatuses")]
  property device_statuses : Array(JSON::Any)?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "scheduledActionsForRule")]
  property scheduled_actions_for_rule : Array(JSON::Any)?
  @[JSON::Field(key: "userStatusOverview")]
  property user_status_overview : DeviceComplianceUserOverview?
  @[JSON::Field(key: "userStatuses")]
  property user_statuses : Array(JSON::Any)?
  property version : Int32?
end
