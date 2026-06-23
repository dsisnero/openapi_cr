require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChatMessageMention
  include Serde::Auto

  property id : Int32?
  @[JSON::Field(key: "mentionText")]
  property mention_text : String?
  property mentioned : ChatMessageMentionedIdentitySet?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
