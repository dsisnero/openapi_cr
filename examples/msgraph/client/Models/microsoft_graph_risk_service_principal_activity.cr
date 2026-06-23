require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRiskServicePrincipalActivity
  include Serde::Auto

  property detail : RiskDetail?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "riskEventTypes")]
  property risk_event_types : Array(String)?
end
