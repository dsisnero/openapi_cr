require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDictionary
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.resultTemplateDictionary: microsoft.graph.resultTemplateDictionary}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
