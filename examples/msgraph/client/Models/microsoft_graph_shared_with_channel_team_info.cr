require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSharedWithChannelTeamInfo < TeamInfo
  include Serde::Auto

  @[JSON::Field(key: "allowedMembers")]
  property allowed_members : Array(JSON::Any)?
  @[JSON::Field(key: "isHostTeam")]
  property is_host_team : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
