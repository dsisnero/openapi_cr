require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSearchResponse
  include Serde::Auto

  @[JSON::Field(key: "hitsContainers")]
  property hits_containers : SearchHitsContainer?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "queryAlterationResponse")]
  property query_alteration_response : AlterationResponse?
  @[JSON::Field(key: "resultTemplates")]
  property result_templates : ResultTemplateDictionary?
  @[JSON::Field(key: "searchTerms")]
  property search_terms : Array(String)?
end
