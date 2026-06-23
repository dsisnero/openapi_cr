require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRecurrenceRange
  include Serde::Auto

  @[JSON::Field(key: "endDate")]
  property end_date : String?
  @[JSON::Field(key: "numberOfOccurrences")]
  property number_of_occurrences : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "recurrenceTimeZone")]
  property recurrence_time_zone : String?
  @[JSON::Field(key: "startDate")]
  property start_date : String?
  property type : RecurrenceRangeType?
end
