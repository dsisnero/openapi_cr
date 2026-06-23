require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAlterationResponse
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "originalQueryString")]
  property original_query_string : String?
  @[JSON::Field(key: "queryAlteration")]
  property query_alteration : SearchAlteration?
  @[JSON::Field(key: "queryAlterationType")]
  property query_alteration_type : SearchAlterationType?
end
