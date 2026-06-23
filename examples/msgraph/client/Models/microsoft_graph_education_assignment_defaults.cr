require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationAssignmentDefaults < Entity
  include Serde::Auto

  @[JSON::Field(key: "addToCalendarAction")]
  property add_to_calendar_action : EducationAddToCalendarOptions?
  @[JSON::Field(key: "addedStudentAction")]
  property added_student_action : EducationAddedStudentAction?
  @[JSON::Field(key: "dueTime")]
  property due_time : String?
  @[JSON::Field(key: "notificationChannelUrl")]
  property notification_channel_url : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
