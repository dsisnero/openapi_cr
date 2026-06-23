require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChat < Entity
  include Serde::Auto

  @[JSON::Field(key: "chatType")]
  property chat_type : ChatType?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "installedApps")]
  property installed_apps : Array(JSON::Any)?
  @[JSON::Field(key: "lastMessagePreview")]
  property last_message_preview : ChatMessageInfo?
  @[JSON::Field(key: "lastUpdatedDateTime")]
  property last_updated_date_time : String?
  property members : Array(JSON::Any)?
  property messages : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "onlineMeetingInfo")]
  property online_meeting_info : TeamworkOnlineMeetingInfo?
  @[JSON::Field(key: "pinnedMessages")]
  property pinned_messages : Array(JSON::Any)?
  property tabs : Array(JSON::Any)?
  @[JSON::Field(key: "tenantId")]
  property tenant_id : String?
  property topic : String?
  property viewpoint : ChatViewpoint?
  @[JSON::Field(key: "webUrl")]
  property web_url : String?
end
