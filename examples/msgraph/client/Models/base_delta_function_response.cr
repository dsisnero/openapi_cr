require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class BaseDeltaFunctionResponse
  include Serde::Auto

  @[JSON::Field(key: "odata_deltaLink")]
  property odata_delta_link : String?
  @[JSON::Field(key: "odata_nextLink")]
  property odata_next_link : String?
end
