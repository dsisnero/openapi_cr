require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamworkNotificationRecipient
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.aadUserNotificationRecipient: microsoft.graph.aadUserNotificationRecipient, #microsoft.graph.channelMembersNotificationRecipient: microsoft.graph.channelMembersNotificationRecipient, #microsoft.graph.chatMembersNotificationRecipient: microsoft.graph.chatMembersNotificationRecipient, #microsoft.graph.teamMembersNotificationRecipient: microsoft.graph.teamMembersNotificationRecipient}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
