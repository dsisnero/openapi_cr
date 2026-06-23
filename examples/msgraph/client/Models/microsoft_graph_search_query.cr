require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSearchQuery
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "queryString")]
  property query_string : String?
end
