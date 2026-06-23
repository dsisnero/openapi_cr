require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCallRecordingEventMessageDetail < EventMessageDetail
  include Serde::Auto

  @[JSON::Field(key: "callId")]
  property call_id : String?
  @[JSON::Field(key: "callRecordingDisplayName")]
  property call_recording_display_name : String?
  @[JSON::Field(key: "callRecordingDuration")]
  property call_recording_duration : String?
  @[JSON::Field(key: "callRecordingStatus")]
  property call_recording_status : CallRecordingStatus?
  @[JSON::Field(key: "callRecordingUrl")]
  property call_recording_url : String?
  property initiator : IdentitySet?
  @[JSON::Field(key: "meetingOrganizer")]
  property meeting_organizer : IdentitySet?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
