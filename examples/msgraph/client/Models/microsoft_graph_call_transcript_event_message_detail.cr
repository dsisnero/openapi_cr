require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCallTranscriptEventMessageDetail < EventMessageDetail
  include Serde::Auto

  @[JSON::Field(key: "callId")]
  property call_id : String?
  @[JSON::Field(key: "callTranscriptICalUid")]
  property call_transcripti_cal_uid : String?
  @[JSON::Field(key: "meetingOrganizer")]
  property meeting_organizer : IdentitySet?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
