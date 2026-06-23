require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSearchHitsContainer
  include Serde::Auto

  property aggregations : SearchAggregation?
  property hits : SearchHit?
  @[JSON::Field(key: "moreResultsAvailable")]
  property more_results_available : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property total : Int32?
end
