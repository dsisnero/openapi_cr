require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAudioRoutingGroup < Entity
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property receivers : Array(String)?
  @[JSON::Field(key: "routingMode")]
  property routing_mode : RoutingMode?
  property sources : Array(String)?
end
