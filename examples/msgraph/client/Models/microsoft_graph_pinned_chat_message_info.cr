require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPinnedChatMessageInfo < Entity
  include Serde::Auto

  property message : ChatMessage?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
