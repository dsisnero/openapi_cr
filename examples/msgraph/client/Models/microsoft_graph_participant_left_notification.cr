require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphParticipantLeftNotification < Entity
  include Serde::Auto

  property call : Call?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "participantId")]
  property participant_id : String?
end
