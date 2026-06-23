require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCall < Entity
  include Serde::Auto

  @[JSON::Field(key: "audioRoutingGroups")]
  property audio_routing_groups : Array(JSON::Any)?
  @[JSON::Field(key: "callChainId")]
  property call_chain_id : String?
  @[JSON::Field(key: "callOptions")]
  property call_options : CallOptions?
  @[JSON::Field(key: "callRoutes")]
  property call_routes : CallRoute?
  @[JSON::Field(key: "callbackUri")]
  property callback_uri : String?
  @[JSON::Field(key: "chatInfo")]
  property chat_info : ChatInfo?
  @[JSON::Field(key: "contentSharingSessions")]
  property content_sharing_sessions : Array(JSON::Any)?
  property direction : CallDirection?
  @[JSON::Field(key: "incomingContext")]
  property incoming_context : IncomingContext?
  @[JSON::Field(key: "mediaConfig")]
  property media_config : MediaConfig?
  @[JSON::Field(key: "mediaState")]
  property media_state : CallMediaState?
  @[JSON::Field(key: "meetingInfo")]
  property meeting_info : MeetingInfo?
  @[JSON::Field(key: "myParticipantId")]
  property my_participant_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property operations : Array(JSON::Any)?
  property participants : Array(JSON::Any)?
  @[JSON::Field(key: "requestedModalities")]
  property requested_modalities : Modality?
  @[JSON::Field(key: "resultInfo")]
  property result_info : ResultInfo?
  property source : ParticipantInfo?
  property state : CallState?
  property subject : String?
  property targets : InvitationParticipantInfo?
  @[JSON::Field(key: "tenantId")]
  property tenant_id : String?
  @[JSON::Field(key: "toneInfo")]
  property tone_info : ToneInfo?
  property transcription : CallTranscriptionInfo?
end
