require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMeetingTimeSuggestionsResult
  include Serde::Auto

  @[JSON::Field(key: "emptySuggestionsReason")]
  property empty_suggestions_reason : String?
  @[JSON::Field(key: "meetingTimeSuggestions")]
  property meeting_time_suggestions : MeetingTimeSuggestion?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
