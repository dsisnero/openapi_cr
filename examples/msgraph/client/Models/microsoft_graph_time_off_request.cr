require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTimeOffRequest < ScheduleChangeRequest
  include Serde::Auto

  @[JSON::Field(key: "endDateTime")]
  property end_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
  @[JSON::Field(key: "timeOffReasonId")]
  property time_off_reason_id : String?
end
