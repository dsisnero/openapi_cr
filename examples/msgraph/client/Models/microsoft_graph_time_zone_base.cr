require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTimeZoneBase
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.customTimeZone: microsoft.graph.customTimeZone}

  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
