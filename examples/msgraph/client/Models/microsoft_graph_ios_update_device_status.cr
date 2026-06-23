require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosUpdateDeviceStatus < Entity
  include Serde::Auto

  @[JSON::Field(key: "complianceGracePeriodExpirationDateTime")]
  property compliance_grace_period_expiration_date_time : String?
  @[JSON::Field(key: "deviceDisplayName")]
  property device_display_name : String?
  @[JSON::Field(key: "deviceId")]
  property device_id : String?
  @[JSON::Field(key: "deviceModel")]
  property device_model : String?
  @[JSON::Field(key: "installStatus")]
  property install_status : IosUpdatesInstallStatus?
  @[JSON::Field(key: "lastReportedDateTime")]
  property last_reported_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "osVersion")]
  property os_version : String?
  property status : ComplianceStatus?
  @[JSON::Field(key: "userId")]
  property user_id : String?
  @[JSON::Field(key: "userName")]
  property user_name : String?
  @[JSON::Field(key: "userPrincipalName")]
  property user_principal_name : String?
end
