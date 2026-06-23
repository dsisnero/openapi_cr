require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEvent < OutlookItem
  include Serde::Auto

  @[JSON::Field(key: "allowNewTimeProposals")]
  property allow_new_time_proposals : Bool?
  property attachments : Array(JSON::Any)?
  property attendees : Attendee?
  property body : ItemBody?
  @[JSON::Field(key: "bodyPreview")]
  property body_preview : String?
  property calendar : Calendar?
  @[JSON::Field(key: "end")]
  property end_escaped : DateTimeTimeZone?
  property extensions : Array(JSON::Any)?
  @[JSON::Field(key: "hasAttachments")]
  property has_attachments : Bool?
  @[JSON::Field(key: "hideAttendees")]
  property hide_attendees : Bool?
  @[JSON::Field(key: "iCalUId")]
  property i_calu_id : String?
  property importance : Importance?
  property instances : Array(JSON::Any)?
  @[JSON::Field(key: "isAllDay")]
  property is_all_day : Bool?
  @[JSON::Field(key: "isCancelled")]
  property is_cancelled : Bool?
  @[JSON::Field(key: "isDraft")]
  property is_draft : Bool?
  @[JSON::Field(key: "isOnlineMeeting")]
  property is_online_meeting : Bool?
  @[JSON::Field(key: "isOrganizer")]
  property is_organizer : Bool?
  @[JSON::Field(key: "isReminderOn")]
  property is_reminder_on : Bool?
  property location : Location?
  property locations : Location?
  @[JSON::Field(key: "multiValueExtendedProperties")]
  property multi_value_extended_properties : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "onlineMeeting")]
  property online_meeting : OnlineMeetingInfo?
  @[JSON::Field(key: "onlineMeetingProvider")]
  property online_meeting_provider : OnlineMeetingProviderType?
  @[JSON::Field(key: "onlineMeetingUrl")]
  property online_meeting_url : String?
  property organizer : Recipient?
  @[JSON::Field(key: "originalEndTimeZone")]
  property original_end_time_zone : String?
  @[JSON::Field(key: "originalStart")]
  property original_start : String?
  @[JSON::Field(key: "originalStartTimeZone")]
  property original_start_time_zone : String?
  property recurrence : PatternedRecurrence?
  @[JSON::Field(key: "reminderMinutesBeforeStart")]
  property reminder_minutes_before_start : Int32?
  @[JSON::Field(key: "responseRequested")]
  property response_requested : Bool?
  @[JSON::Field(key: "responseStatus")]
  property response_status : ResponseStatus?
  property sensitivity : Sensitivity?
  @[JSON::Field(key: "seriesMasterId")]
  property series_master_id : String?
  @[JSON::Field(key: "showAs")]
  property show_as : FreeBusyStatus?
  @[JSON::Field(key: "singleValueExtendedProperties")]
  property single_value_extended_properties : Array(JSON::Any)?
  property start : DateTimeTimeZone?
  property subject : String?
  @[JSON::Field(key: "transactionId")]
  property transaction_id : String?
  property type : EventType?
  @[JSON::Field(key: "webLink")]
  property web_link : String?
end
