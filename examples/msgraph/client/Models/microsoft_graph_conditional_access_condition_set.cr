require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConditionalAccessConditionSet
  include Serde::Auto

  property applications : ConditionalAccessApplications?
  @[JSON::Field(key: "clientAppTypes")]
  property client_app_types : Array(JSON::Any)?
  @[JSON::Field(key: "clientApplications")]
  property client_applications : ConditionalAccessClientApplications?
  property devices : ConditionalAccessDevices?
  property locations : ConditionalAccessLocations?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property platforms : ConditionalAccessPlatforms?
  @[JSON::Field(key: "servicePrincipalRiskLevels")]
  property service_principal_risk_levels : Array(JSON::Any)?
  @[JSON::Field(key: "signInRiskLevels")]
  property sign_in_risk_levels : Array(JSON::Any)?
  @[JSON::Field(key: "userRiskLevels")]
  property user_risk_levels : Array(JSON::Any)?
  property users : ConditionalAccessUsers?
end
