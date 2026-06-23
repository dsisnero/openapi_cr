require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEdgeSearchEngineBase
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.edgeSearchEngine: microsoft.graph.edgeSearchEngine, #microsoft.graph.edgeSearchEngineCustom: microsoft.graph.edgeSearchEngineCustom}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
