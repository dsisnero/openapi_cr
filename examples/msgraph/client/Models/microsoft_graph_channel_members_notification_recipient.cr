require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChannelMembersNotificationRecipient < TeamworkNotificationRecipient
  include Serde::Auto

  @[JSON::Field(key: "channelId")]
  property channel_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "teamId")]
  property team_id : String?
end
