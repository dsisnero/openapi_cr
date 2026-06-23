require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIdentityProtectionRoot
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "riskDetections")]
  property risk_detections : Array(JSON::Any)?
  @[JSON::Field(key: "riskyServicePrincipals")]
  property risky_service_principals : Array(JSON::Any)?
  @[JSON::Field(key: "riskyUsers")]
  property risky_users : Array(JSON::Any)?
  @[JSON::Field(key: "servicePrincipalRiskDetections")]
  property service_principal_risk_detections : Array(JSON::Any)?
end
