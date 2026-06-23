require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCallRoute
  include Serde::Auto

  property final : IdentitySet?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property original : IdentitySet?
  @[JSON::Field(key: "routingType")]
  property routing_type : RoutingType?
end
