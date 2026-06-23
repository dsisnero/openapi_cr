require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChatMessageInfo < Entity
  include Serde::Auto

  property body : ItemBody?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "eventDetail")]
  property event_detail : EventMessageDetail?
  property from : ChatMessageFromIdentitySet?
  @[JSON::Field(key: "isDeleted")]
  property is_deleted : Bool?
  @[JSON::Field(key: "messageType")]
  property message_type : ChatMessageType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
