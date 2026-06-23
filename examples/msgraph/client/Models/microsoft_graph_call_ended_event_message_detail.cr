require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCallEndedEventMessageDetail < EventMessageDetail
  include Serde::Auto

  @[JSON::Field(key: "callDuration")]
  property call_duration : String?
  @[JSON::Field(key: "callEventType")]
  property call_event_type : TeamworkCallEventType?
  @[JSON::Field(key: "callId")]
  property call_id : String?
  @[JSON::Field(key: "callParticipants")]
  property call_participants : CallParticipantInfo?
  property initiator : IdentitySet?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
