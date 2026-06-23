require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamCreatedEventMessageDetail < EventMessageDetail
  include Serde::Auto

  property initiator : IdentitySet?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "teamDescription")]
  property team_description : String?
  @[JSON::Field(key: "teamDisplayName")]
  property team_display_name : String?
  @[JSON::Field(key: "teamId")]
  property team_id : String?
end
