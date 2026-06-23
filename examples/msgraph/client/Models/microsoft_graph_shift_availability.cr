require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphShiftAvailability
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property recurrence : PatternedRecurrence?
  @[JSON::Field(key: "timeSlots")]
  property time_slots : TimeRange?
  @[JSON::Field(key: "timeZone")]
  property time_zone : String?
end
