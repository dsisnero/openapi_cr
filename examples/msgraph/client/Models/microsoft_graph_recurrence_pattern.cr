require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRecurrencePattern
  include Serde::Auto

  @[JSON::Field(key: "dayOfMonth")]
  property day_of_month : Int32?
  @[JSON::Field(key: "daysOfWeek")]
  property days_of_week : DayOfWeek?
  @[JSON::Field(key: "firstDayOfWeek")]
  property first_day_of_week : DayOfWeek?
  property index : WeekIndex?
  property interval : Int32?
  property month : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property type : RecurrencePatternType?
end
