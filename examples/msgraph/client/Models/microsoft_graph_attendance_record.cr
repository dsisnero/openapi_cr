require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAttendanceRecord < Entity
  include Serde::Auto

  @[JSON::Field(key: "attendanceIntervals")]
  property attendance_intervals : AttendanceInterval?
  @[JSON::Field(key: "emailAddress")]
  property email_address : String?
  property identity : Identity?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property role : String?
  @[JSON::Field(key: "totalAttendanceInSeconds")]
  property total_attendance_in_seconds : Int32?
end
