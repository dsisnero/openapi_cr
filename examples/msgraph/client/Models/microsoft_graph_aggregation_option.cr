require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAggregationOption
  include Serde::Auto

  @[JSON::Field(key: "bucketDefinition")]
  property bucket_definition : BucketAggregationDefinition?
  property field : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property size : Int32?
end
