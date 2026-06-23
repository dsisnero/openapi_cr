require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIncomingContext
  include Serde::Auto

  @[JSON::Field(key: "observedParticipantId")]
  property observed_participant_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "onBehalfOf")]
  property on_behalf_of : IdentitySet?
  @[JSON::Field(key: "sourceParticipantId")]
  property source_participant_id : String?
  property transferor : IdentitySet?
end
