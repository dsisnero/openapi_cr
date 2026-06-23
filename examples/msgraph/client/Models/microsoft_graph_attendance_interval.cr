require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAttendanceInterval
  include Serde::Auto

  @[JSON::Field(key: "durationInSeconds")]
  property duration_in_seconds : Int32?
  @[JSON::Field(key: "joinDateTime")]
  property join_date_time : String?
  @[JSON::Field(key: "leaveDateTime")]
  property leave_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
