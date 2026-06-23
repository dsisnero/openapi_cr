require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBookingWorkHours
  include Serde::Auto

  property day : DayOfWeek?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "timeSlots")]
  property time_slots : BookingWorkTimeSlot?
end
