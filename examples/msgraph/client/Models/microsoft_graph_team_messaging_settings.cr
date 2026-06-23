require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamMessagingSettings
  include Serde::Auto

  @[JSON::Field(key: "allowChannelMentions")]
  property allow_channel_mentions : Bool?
  @[JSON::Field(key: "allowOwnerDeleteMessages")]
  property allow_owner_delete_messages : Bool?
  @[JSON::Field(key: "allowTeamMentions")]
  property allow_team_mentions : Bool?
  @[JSON::Field(key: "allowUserDeleteMessages")]
  property allow_user_delete_messages : Bool?
  @[JSON::Field(key: "allowUserEditMessages")]
  property allow_user_edit_messages : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
