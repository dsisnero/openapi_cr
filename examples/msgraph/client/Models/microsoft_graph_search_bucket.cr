require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSearchBucket
  include Serde::Auto

  @[JSON::Field(key: "aggregationFilterToken")]
  property aggregation_filter_token : String?
  property count : Int32?
  property key : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
