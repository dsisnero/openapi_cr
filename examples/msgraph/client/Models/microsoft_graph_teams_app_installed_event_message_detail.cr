require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamsAppInstalledEventMessageDetail < EventMessageDetail
  include Serde::Auto

  property initiator : IdentitySet?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "teamsAppDisplayName")]
  property teams_app_display_name : String?
  @[JSON::Field(key: "teamsAppId")]
  property teams_app_id : String?
end
