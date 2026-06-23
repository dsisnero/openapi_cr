require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSearchAggregation
  include Serde::Auto

  property buckets : SearchBucket?
  property field : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
