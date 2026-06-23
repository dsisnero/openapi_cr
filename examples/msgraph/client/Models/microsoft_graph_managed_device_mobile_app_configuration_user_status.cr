require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedDeviceMobileAppConfigurationUserStatus < Entity
  include Serde::Auto

  @[JSON::Field(key: "devicesCount")]
  property devices_count : Int32?
  @[JSON::Field(key: "lastReportedDateTime")]
  property last_reported_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property status : ComplianceStatus?
  @[JSON::Field(key: "userDisplayName")]
  property user_display_name : String?
  @[JSON::Field(key: "userPrincipalName")]
  property user_principal_name : String?
end
