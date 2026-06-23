require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphScoredEmailAddress
  include Serde::Auto

  property address : String?
  @[JSON::Field(key: "itemId")]
  property item_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "relevanceScore")]
  property relevance_score : ReferenceNumeric?
  @[JSON::Field(key: "selectionLikelihood")]
  property selection_likelihood : SelectionLikelihoodInfo?
end
