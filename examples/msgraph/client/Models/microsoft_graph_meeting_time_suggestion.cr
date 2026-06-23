require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphMeetingTimeSuggestion
  include Serde::Auto

  @[JSON::Field(key: "attendeeAvailability")]
  property attendee_availability : AttendeeAvailability?
  property confidence : ReferenceNumeric?
  property locations : Location?
  @[JSON::Field(key: "meetingTimeSlot")]
  property meeting_time_slot : TimeSlot?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property order : Int32?
  @[JSON::Field(key: "organizerAvailability")]
  property organizer_availability : FreeBusyStatus?
  @[JSON::Field(key: "suggestionReason")]
  property suggestion_reason : String?
end
