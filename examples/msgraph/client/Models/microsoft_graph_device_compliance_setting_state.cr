require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceComplianceSettingState < Entity
  include Serde::Auto

  @[JSON::Field(key: "complianceGracePeriodExpirationDateTime")]
  property compliance_grace_period_expiration_date_time : String?
  @[JSON::Field(key: "deviceId")]
  property device_id : String?
  @[JSON::Field(key: "deviceModel")]
  property device_model : String?
  @[JSON::Field(key: "deviceName")]
  property device_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property setting : String?
  @[JSON::Field(key: "settingName")]
  property setting_name : String?
  property state : ComplianceStatus?
  @[JSON::Field(key: "userEmail")]
  property user_email : String?
  @[JSON::Field(key: "userId")]
  property user_id : String?
  @[JSON::Field(key: "userName")]
  property user_name : String?
  @[JSON::Field(key: "userPrincipalName")]
  property user_principal_name : String?
end
