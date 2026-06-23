require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphParticipantJoiningNotification < Entity
  include Serde::Auto

  property call : Call?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
