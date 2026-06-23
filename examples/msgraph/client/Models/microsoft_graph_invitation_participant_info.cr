require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphInvitationParticipantInfo
  include Serde::Auto

  property hidden : Bool?
  property identity : IdentitySet?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "participantId")]
  property participant_id : String?
  @[JSON::Field(key: "removeFromDefaultAudioRoutingGroup")]
  property remove_from_default_audio_routing_group : Bool?
  @[JSON::Field(key: "replacesCallId")]
  property replaces_call_id : String?
end
