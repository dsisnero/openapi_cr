require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphInviteNewBotResponse < ParticipantJoiningResponse
  include Serde::Auto

  @[JSON::Field(key: "inviteUri")]
  property invite_uri : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
