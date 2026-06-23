require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChatMessage < Entity
  include Serde::Auto

  property attachments : ChatMessageAttachment?
  property body : ItemBody?
  @[JSON::Field(key: "channelIdentity")]
  property channel_identity : ChannelIdentity?
  @[JSON::Field(key: "chatId")]
  property chat_id : String?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "deletedDateTime")]
  property deleted_date_time : String?
  property etag : String?
  @[JSON::Field(key: "eventDetail")]
  property event_detail : EventMessageDetail?
  property from : ChatMessageFromIdentitySet?
  @[JSON::Field(key: "hostedContents")]
  property hosted_contents : Array(JSON::Any)?
  property importance : ChatMessageImportance?
  @[JSON::Field(key: "lastEditedDateTime")]
  property last_edited_date_time : String?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  property locale : String?
  property mentions : ChatMessageMention?
  @[JSON::Field(key: "messageType")]
  property message_type : ChatMessageType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "policyViolation")]
  property policy_violation : ChatMessagePolicyViolation?
  property reactions : ChatMessageReaction?
  property replies : Array(JSON::Any)?
  @[JSON::Field(key: "replyToId")]
  property reply_to_id : String?
  property subject : String?
  property summary : String?
  @[JSON::Field(key: "webUrl")]
  property web_url : String?
end
