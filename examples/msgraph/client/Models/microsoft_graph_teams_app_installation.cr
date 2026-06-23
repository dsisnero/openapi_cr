require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamsAppInstallation < Entity
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "teamsApp")]
  property teams_app : TeamsApp?
  @[JSON::Field(key: "teamsAppDefinition")]
  property teams_app_definition : TeamsAppDefinition?
end
