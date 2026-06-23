require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUserTeamwork < Entity
  include Serde::Auto

  @[JSON::Field(key: "associatedTeams")]
  property associated_teams : Array(JSON::Any)?
  @[JSON::Field(key: "installedApps")]
  property installed_apps : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
