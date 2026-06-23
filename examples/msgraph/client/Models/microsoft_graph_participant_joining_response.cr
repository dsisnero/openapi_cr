require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphParticipantJoiningResponse
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.acceptJoinResponse: microsoft.graph.acceptJoinResponse, #microsoft.graph.inviteNewBotResponse: microsoft.graph.inviteNewBotResponse, #microsoft.graph.rejectJoinResponse: microsoft.graph.rejectJoinResponse}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
