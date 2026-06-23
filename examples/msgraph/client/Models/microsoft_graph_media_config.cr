require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMediaConfig
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.appHostedMediaConfig: microsoft.graph.appHostedMediaConfig, #microsoft.graph.serviceHostedMediaConfig: microsoft.graph.serviceHostedMediaConfig}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
