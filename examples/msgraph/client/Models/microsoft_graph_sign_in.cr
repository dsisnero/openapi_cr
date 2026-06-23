require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSignIn < Entity
  include Serde::Auto

  @[JSON::Field(key: "appDisplayName")]
  property app_display_name : String?
  @[JSON::Field(key: "appId")]
  property app_id : String?
  @[JSON::Field(key: "appliedConditionalAccessPolicies")]
  property applied_conditional_access_policies : AppliedConditionalAccessPolicy?
  @[JSON::Field(key: "clientAppUsed")]
  property client_app_used : String?
  @[JSON::Field(key: "conditionalAccessStatus")]
  property conditional_access_status : ConditionalAccessStatus?
  @[JSON::Field(key: "correlationId")]
  property correlation_id : String?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "deviceDetail")]
  property device_detail : DeviceDetail?
  @[JSON::Field(key: "ipAddress")]
  property ip_address : String?
  @[JSON::Field(key: "isInteractive")]
  property is_interactive : Bool?
  property location : SignInLocation?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "resourceDisplayName")]
  property resource_display_name : String?
  @[JSON::Field(key: "resourceId")]
  property resource_id : String?
  @[JSON::Field(key: "riskDetail")]
  property risk_detail : RiskDetail?
  @[JSON::Field(key: "riskEventTypes")]
  property risk_event_types : RiskEventType?
  @[JSON::Field(key: "riskEventTypes_v2")]
  property risk_event_types_v2 : Array(String)?
  @[JSON::Field(key: "riskLevelAggregated")]
  property risk_level_aggregated : RiskLevel?
  @[JSON::Field(key: "riskLevelDuringSignIn")]
  property risk_level_during_sign_in : RiskLevel?
  @[JSON::Field(key: "riskState")]
  property risk_state : RiskState?
  property status : SignInStatus?
  @[JSON::Field(key: "userDisplayName")]
  property user_display_name : String?
  @[JSON::Field(key: "userId")]
  property user_id : String?
  @[JSON::Field(key: "userPrincipalName")]
  property user_principal_name : String?
end
