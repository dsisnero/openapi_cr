require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkingHours
  include Serde::Auto

  @[JSON::Field(key: "daysOfWeek")]
  property days_of_week : DayOfWeek?
  @[JSON::Field(key: "endTime")]
  property end_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "startTime")]
  property start_time : String?
  @[JSON::Field(key: "timeZone")]
  property time_zone : TimeZoneBase?
end
