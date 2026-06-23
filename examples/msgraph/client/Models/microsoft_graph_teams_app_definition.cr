require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamsAppDefinition < Entity
  include Serde::Auto

  property bot : TeamworkBot?
  @[JSON::Field(key: "createdBy")]
  property created_by : IdentitySet?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "publishingState")]
  property publishing_state : TeamsAppPublishingState?
  @[JSON::Field(key: "shortDescription")]
  property short_description : String?
  @[JSON::Field(key: "teamsAppId")]
  property teams_app_id : String?
  property version : String?
end
