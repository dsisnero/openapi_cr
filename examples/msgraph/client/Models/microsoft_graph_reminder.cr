require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphReminder
  include Serde::Auto

  @[JSON::Field(key: "changeKey")]
  property change_key : String?
  @[JSON::Field(key: "eventEndTime")]
  property event_end_time : DateTimeTimeZone?
  @[JSON::Field(key: "eventId")]
  property event_id : String?
  @[JSON::Field(key: "eventLocation")]
  property event_location : Location?
  @[JSON::Field(key: "eventStartTime")]
  property event_start_time : DateTimeTimeZone?
  @[JSON::Field(key: "eventSubject")]
  property event_subject : String?
  @[JSON::Field(key: "eventWebLink")]
  property event_web_link : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "reminderFireTime")]
  property reminder_fire_time : DateTimeTimeZone?
end
