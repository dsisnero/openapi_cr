require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSearchAlteration
  include Serde::Auto

  @[JSON::Field(key: "alteredHighlightedQueryString")]
  property altered_highlighted_query_string : String?
  @[JSON::Field(key: "alteredQueryString")]
  property altered_query_string : String?
  @[JSON::Field(key: "alteredQueryTokens")]
  property altered_query_tokens : AlteredQueryToken?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
