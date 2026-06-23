require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChatMembersNotificationRecipient < TeamworkNotificationRecipient
  include Serde::Auto

  @[JSON::Field(key: "chatId")]
  property chat_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
