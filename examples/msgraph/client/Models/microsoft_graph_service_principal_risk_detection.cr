require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphServicePrincipalRiskDetection < Entity
  include Serde::Auto

  property activity : ActivityType?
  @[JSON::Field(key: "activityDateTime")]
  property activity_date_time : String?
  @[JSON::Field(key: "additionalInfo")]
  property additional_info : String?
  @[JSON::Field(key: "appId")]
  property app_id : String?
  @[JSON::Field(key: "correlationId")]
  property correlation_id : String?
  @[JSON::Field(key: "detectedDateTime")]
  property detected_date_time : String?
  @[JSON::Field(key: "detectionTimingType")]
  property detection_timing_type : RiskDetectionTimingType?
  @[JSON::Field(key: "ipAddress")]
  property ip_address : String?
  @[JSON::Field(key: "keyIds")]
  property key_ids : Array(String)?
  @[JSON::Field(key: "lastUpdatedDateTime")]
  property last_updated_date_time : String?
  property location : SignInLocation?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "requestId")]
  property request_id : String?
  @[JSON::Field(key: "riskDetail")]
  property risk_detail : RiskDetail?
  @[JSON::Field(key: "riskEventType")]
  property risk_event_type : String?
  @[JSON::Field(key: "riskLevel")]
  property risk_level : RiskLevel?
  @[JSON::Field(key: "riskState")]
  property risk_state : RiskState?
  @[JSON::Field(key: "servicePrincipalDisplayName")]
  property service_principal_display_name : String?
  @[JSON::Field(key: "servicePrincipalId")]
  property service_principal_id : String?
  property source : String?
  @[JSON::Field(key: "tokenIssuerType")]
  property token_issuer_type : TokenIssuerType?
end
