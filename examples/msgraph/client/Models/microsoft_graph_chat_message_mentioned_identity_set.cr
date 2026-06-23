require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChatMessageMentionedIdentitySet < IdentitySet
  include Serde::Auto

  property conversation : TeamworkConversationIdentity?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
