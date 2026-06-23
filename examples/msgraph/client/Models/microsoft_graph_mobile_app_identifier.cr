require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMobileAppIdentifier
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.androidMobileAppIdentifier: microsoft.graph.androidMobileAppIdentifier, #microsoft.graph.iosMobileAppIdentifier: microsoft.graph.iosMobileAppIdentifier}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
