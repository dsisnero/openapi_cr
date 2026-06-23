require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMeetingParticipants
  include Serde::Auto

  property attendees : MeetingParticipantInfo?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property organizer : MeetingParticipantInfo?
end
