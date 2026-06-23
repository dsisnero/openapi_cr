require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRiskyUser < Entity
  include Serde::Auto

  property history : Array(JSON::Any)?
  @[JSON::Field(key: "isDeleted")]
  property is_deleted : Bool?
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
  @[JSON::Field(key: "userDisplayName")]
  property user_display_name : String?
  @[JSON::Field(key: "userPrincipalName")]
  property user_principal_name : String?
end
