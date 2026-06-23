require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamworkConversationIdentity < Identity
  include Serde::Auto

  @[JSON::Field(key: "conversationIdentityType")]
  property conversation_identity_type : TeamworkConversationIdentityType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
