require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedAppRegistration < Entity
  include Serde::Auto

  @[JSON::Field(key: "appIdentifier")]
  property app_identifier : MobileAppIdentifier?
  @[JSON::Field(key: "applicationVersion")]
  property application_version : String?
  @[JSON::Field(key: "appliedPolicies")]
  property applied_policies : Array(JSON::Any)?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "deviceName")]
  property device_name : String?
  @[JSON::Field(key: "deviceTag")]
  property device_tag : String?
  @[JSON::Field(key: "deviceType")]
  property device_type : String?
  @[JSON::Field(key: "flaggedReasons")]
  property flagged_reasons : Array(JSON::Any)?
  @[JSON::Field(key: "intendedPolicies")]
  property intended_policies : Array(JSON::Any)?
  @[JSON::Field(key: "lastSyncDateTime")]
  property last_sync_date_time : String?
  @[JSON::Field(key: "managementSdkVersion")]
  property management_sdk_version : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property operations : Array(JSON::Any)?
  @[JSON::Field(key: "platformVersion")]
  property platform_version : String?
  @[JSON::Field(key: "userId")]
  property user_id : String?
  property version : String?
end
