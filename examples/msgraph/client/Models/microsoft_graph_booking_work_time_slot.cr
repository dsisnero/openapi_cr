require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBookingWorkTimeSlot
  include Serde::Auto

  @[JSON::Field(key: "endTime")]
  property end_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "startTime")]
  property start_time : String?
end
