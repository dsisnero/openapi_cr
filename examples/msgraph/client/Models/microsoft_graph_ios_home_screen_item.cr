require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosHomeScreenItem
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.iosHomeScreenApp: microsoft.graph.iosHomeScreenApp, #microsoft.graph.iosHomeScreenFolder: microsoft.graph.iosHomeScreenFolder}

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
