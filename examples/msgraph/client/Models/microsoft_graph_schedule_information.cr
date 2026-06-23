require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphScheduleInformation
  include Serde::Auto

  @[JSON::Field(key: "availabilityView")]
  property availability_view : String?
  property error : FreeBusyError?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "scheduleId")]
  property schedule_id : String?
  @[JSON::Field(key: "scheduleItems")]
  property schedule_items : ScheduleItem?
  @[JSON::Field(key: "workingHours")]
  property working_hours : WorkingHours?
end
