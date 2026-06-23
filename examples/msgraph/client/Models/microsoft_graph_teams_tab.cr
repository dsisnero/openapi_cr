require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamsTab < Entity
  include Serde::Auto

  property configuration : TeamsTabConfiguration?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "teamsApp")]
  property teams_app : TeamsApp?
  @[JSON::Field(key: "webUrl")]
  property web_url : String?
end
