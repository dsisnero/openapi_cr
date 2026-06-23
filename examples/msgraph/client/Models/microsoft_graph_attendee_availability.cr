require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAttendeeAvailability
  include Serde::Auto

  property attendee : AttendeeBase?
  property availability : FreeBusyStatus?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
