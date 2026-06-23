require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOrganizerMeetingInfo < MeetingInfo
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property organizer : IdentitySet?
end
