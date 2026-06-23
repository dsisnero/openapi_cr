require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRiskyServicePrincipalHistoryItem < RiskyServicePrincipal
  include Serde::Auto

  property activity : RiskServicePrincipalActivity?
  @[JSON::Field(key: "initiatedBy")]
  property initiated_by : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
