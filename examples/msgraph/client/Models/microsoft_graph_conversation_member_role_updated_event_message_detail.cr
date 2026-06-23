require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConversationMemberRoleUpdatedEventMessageDetail < EventMessageDetail
  include Serde::Auto

  @[JSON::Field(key: "conversationMemberRoles")]
  property conversation_member_roles : Array(String)?
  @[JSON::Field(key: "conversationMemberUser")]
  property conversation_member_user : TeamworkUserIdentity?
  property initiator : IdentitySet?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
