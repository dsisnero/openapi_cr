require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphRecommendedAction
  include Serde::Auto

  @[JSON::Field(key: "actionWebUrl")]
  property action_web_url : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "potentialScoreImpact")]
  property potential_score_impact : ReferenceNumeric?
  property title : String?
end
