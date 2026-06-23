require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphInitiator < Identity
  include Serde::Auto

  @[JSON::Field(key: "initiatorType")]
  property initiator_type : InitiatorType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
