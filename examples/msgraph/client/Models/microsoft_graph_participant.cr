require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphParticipant < Entity
  include Serde::Auto

  property info : ParticipantInfo?
  @[JSON::Field(key: "isInLobby")]
  property is_in_lobby : Bool?
  @[JSON::Field(key: "isMuted")]
  property is_muted : Bool?
  @[JSON::Field(key: "mediaStreams")]
  property media_streams : MediaStream?
  property metadata : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "recordingInfo")]
  property recording_info : RecordingInfo?
end
