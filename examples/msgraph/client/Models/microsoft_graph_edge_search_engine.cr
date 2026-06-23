require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEdgeSearchEngine < EdgeSearchEngineBase
  include Serde::Auto

  @[JSON::Field(key: "edgeSearchEngineType")]
  property edge_search_engine_type : EdgeSearchEngineType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
