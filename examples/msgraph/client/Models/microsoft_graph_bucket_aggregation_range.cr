require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBucketAggregationRange
  include Serde::Auto

  property from : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property to : String?
end
