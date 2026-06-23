require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChatRenamedEventMessageDetail < EventMessageDetail
  include Serde::Auto

  @[JSON::Field(key: "chatDisplayName")]
  property chat_display_name : String?
  @[JSON::Field(key: "chatId")]
  property chat_id : String?
  property initiator : IdentitySet?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
