require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPost < OutlookItem
  include Serde::Auto

  property attachments : Array(JSON::Any)?
  property body : ItemBody?
  @[JSON::Field(key: "conversationId")]
  property conversation_id : String?
  @[JSON::Field(key: "conversationThreadId")]
  property conversation_thread_id : String?
  property extensions : Array(JSON::Any)?
  property from : Recipient?
  @[JSON::Field(key: "hasAttachments")]
  property has_attachments : Bool?
  @[JSON::Field(key: "inReplyTo")]
  property in_reply_to : Post?
  @[JSON::Field(key: "multiValueExtendedProperties")]
  property multi_value_extended_properties : Array(JSON::Any)?
  @[JSON::Field(key: "newParticipants")]
  property new_participants : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "receivedDateTime")]
  property received_date_time : String?
  property sender : Recipient?
  @[JSON::Field(key: "singleValueExtendedProperties")]
  property single_value_extended_properties : Array(JSON::Any)?
end
