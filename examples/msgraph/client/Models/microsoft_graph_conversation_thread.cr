require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConversationThread < Entity
  include Serde::Auto

  @[JSON::Field(key: "ccRecipients")]
  property cc_recipients : Array(JSON::Any)?
  @[JSON::Field(key: "hasAttachments")]
  property has_attachments : Bool?
  @[JSON::Field(key: "isLocked")]
  property is_locked : Bool?
  @[JSON::Field(key: "lastDeliveredDateTime")]
  property last_delivered_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property posts : Array(JSON::Any)?
  property preview : String?
  @[JSON::Field(key: "toRecipients")]
  property to_recipients : Array(JSON::Any)?
  property topic : String?
  @[JSON::Field(key: "uniqueSenders")]
  property unique_senders : Array(String)?
end
