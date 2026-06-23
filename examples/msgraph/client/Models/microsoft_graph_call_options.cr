require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCallOptions
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.incomingCallOptions: microsoft.graph.incomingCallOptions, #microsoft.graph.outgoingCallOptions: microsoft.graph.outgoingCallOptions}

  @[JSON::Field(key: "hideBotAfterEscalation")]
  property hide_bot_after_escalation : Bool?
  @[JSON::Field(key: "isContentSharingNotificationEnabled")]
  property is_content_sharing_notification_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
