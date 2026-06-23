require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIpRange
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.iPv4CidrRange: microsoft.graph.iPv4CidrRange, #microsoft.graph.iPv4Range: microsoft.graph.iPv4Range, #microsoft.graph.iPv6CidrRange: microsoft.graph.iPv6CidrRange, #microsoft.graph.iPv6Range: microsoft.graph.iPv6Range}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
