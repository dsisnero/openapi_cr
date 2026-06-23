require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChatMessageAttachment
  include Serde::Auto

  property content : String?
  @[JSON::Field(key: "contentType")]
  property content_type : String?
  @[JSON::Field(key: "contentUrl")]
  property content_url : String?
  property id : String?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "teamsAppId")]
  property teams_app_id : String?
  @[JSON::Field(key: "thumbnailUrl")]
  property thumbnail_url : String?
end
