require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEdgeSearchEngineCustom < EdgeSearchEngineBase
  include Serde::Auto

  @[JSON::Field(key: "edgeSearchEngineOpenSearchXmlUrl")]
  property edge_search_engine_open_search_xml_url : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
