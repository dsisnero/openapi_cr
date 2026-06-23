require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChatInfo
  include Serde::Auto

  @[JSON::Field(key: "messageId")]
  property message_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "replyChainMessageId")]
  property reply_chain_message_id : String?
  @[JSON::Field(key: "threadId")]
  property thread_id : String?
end
