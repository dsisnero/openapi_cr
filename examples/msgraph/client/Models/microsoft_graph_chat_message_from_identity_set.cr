require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChatMessageFromIdentitySet < IdentitySet
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
