require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUserActivity < Entity
  include Serde::Auto

  @[JSON::Field(key: "activationUrl")]
  property activation_url : String?
  @[JSON::Field(key: "activitySourceHost")]
  property activity_source_host : String?
  @[JSON::Field(key: "appActivityId")]
  property app_activity_id : String?
  @[JSON::Field(key: "appDisplayName")]
  property app_display_name : String?
  @[JSON::Field(key: "contentInfo")]
  property content_info : Json?
  @[JSON::Field(key: "contentUrl")]
  property content_url : String?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "expirationDateTime")]
  property expiration_date_time : String?
  @[JSON::Field(key: "fallbackUrl")]
  property fallback_url : String?
  @[JSON::Field(key: "historyItems")]
  property history_items : Array(JSON::Any)?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property status : Status?
  @[JSON::Field(key: "userTimezone")]
  property user_timezone : String?
  @[JSON::Field(key: "visualElements")]
  property visual_elements : VisualInfo?
end
