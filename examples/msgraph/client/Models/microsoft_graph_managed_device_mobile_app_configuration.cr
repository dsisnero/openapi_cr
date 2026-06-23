require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedDeviceMobileAppConfiguration < Entity
  include Serde::Auto

  property assignments : Array(JSON::Any)?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property description : String?
  @[JSON::Field(key: "deviceStatusSummary")]
  property device_status_summary : ManagedDeviceMobileAppConfigurationDeviceSummary?
  @[JSON::Field(key: "deviceStatuses")]
  property device_statuses : Array(JSON::Any)?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "targetedMobileApps")]
  property targeted_mobile_apps : Array(String)?
  @[JSON::Field(key: "userStatusSummary")]
  property user_status_summary : ManagedDeviceMobileAppConfigurationUserSummary?
  @[JSON::Field(key: "userStatuses")]
  property user_statuses : Array(JSON::Any)?
  property version : Int32?
end
