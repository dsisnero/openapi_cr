require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBucketAggregationDefinition
  include Serde::Auto

  @[JSON::Field(key: "isDescending")]
  property is_descending : Bool?
  @[JSON::Field(key: "minimumCount")]
  property minimum_count : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "prefixFilter")]
  property prefix_filter : String?
  property ranges : BucketAggregationRange?
  @[JSON::Field(key: "sortBy")]
  property sort_by : BucketAggregationSortProperty?
end
