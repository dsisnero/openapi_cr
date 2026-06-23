require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRiskyServicePrincipal < Entity
  include Serde::Auto

  @[JSON::Field(key: "appId")]
  property app_id : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property history : Array(JSON::Any)?
  @[JSON::Field(key: "isEnabled")]
  property is_enabled : Bool?
  @[JSON::Field(key: "isProcessing")]
  property is_processing : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "riskDetail")]
  property risk_detail : RiskDetail?
  @[JSON::Field(key: "riskLastUpdatedDateTime")]
  property risk_last_updated_date_time : String?
  @[JSON::Field(key: "riskLevel")]
  property risk_level : RiskLevel?
  @[JSON::Field(key: "riskState")]
  property risk_state : RiskState?
  @[JSON::Field(key: "servicePrincipalType")]
  property service_principal_type : String?
end
