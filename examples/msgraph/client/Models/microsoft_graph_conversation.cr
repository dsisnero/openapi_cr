require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConversation < Entity
  include Serde::Auto

  @[JSON::Field(key: "hasAttachments")]
  property has_attachments : Bool?
  @[JSON::Field(key: "lastDeliveredDateTime")]
  property last_delivered_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property preview : String?
  property threads : Array(JSON::Any)?
  property topic : String?
  @[JSON::Field(key: "uniqueSenders")]
  property unique_senders : Array(String)?
end
