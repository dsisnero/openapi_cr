require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMeetingAttendanceReport < Entity
  include Serde::Auto

  @[JSON::Field(key: "attendanceRecords")]
  property attendance_records : Array(JSON::Any)?
  @[JSON::Field(key: "meetingEndDateTime")]
  property meeting_end_date_time : String?
  @[JSON::Field(key: "meetingStartDateTime")]
  property meeting_start_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "totalParticipantCount")]
  property total_participant_count : Int32?
end
