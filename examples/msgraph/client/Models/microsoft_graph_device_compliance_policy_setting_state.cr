require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceCompliancePolicySettingState
  include Serde::Auto

  @[JSON::Field(key: "currentValue")]
  property current_value : String?
  @[JSON::Field(key: "errorCode")]
  property error_code : Int32?
  @[JSON::Field(key: "errorDescription")]
  property error_description : String?
  @[JSON::Field(key: "instanceDisplayName")]
  property instance_display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property setting : String?
  @[JSON::Field(key: "settingName")]
  property setting_name : String?
  property sources : SettingSource?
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
