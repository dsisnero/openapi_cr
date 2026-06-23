require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRiskyUserHistoryItem < RiskyUser
  include Serde::Auto

  property activity : RiskUserActivity?
  @[JSON::Field(key: "initiatedBy")]
  property initiated_by : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "userId")]
  property user_id : String?
end
