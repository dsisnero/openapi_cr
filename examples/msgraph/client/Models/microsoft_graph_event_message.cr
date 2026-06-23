require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEventMessage < Message
  include Serde::Auto

  @[JSON::Field(key: "endDateTime")]
  property end_date_time : DateTimeTimeZone?
  property event : Event?
  @[JSON::Field(key: "isAllDay")]
  property is_all_day : Bool?
  @[JSON::Field(key: "isDelegated")]
  property is_delegated : Bool?
  @[JSON::Field(key: "isOutOfDate")]
  property is_out_of_date : Bool?
  property location : Location?
  @[JSON::Field(key: "meetingMessageType")]
  property meeting_message_type : MeetingMessageType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property recurrence : PatternedRecurrence?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : DateTimeTimeZone?
  property type : EventType?
end
