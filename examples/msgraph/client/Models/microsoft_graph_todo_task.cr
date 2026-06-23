require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTodoTask < Entity
  include Serde::Auto

  @[JSON::Field(key: "attachmentSessions")]
  property attachment_sessions : Array(JSON::Any)?
  property attachments : Array(JSON::Any)?
  property body : ItemBody?
  @[JSON::Field(key: "bodyLastModifiedDateTime")]
  property body_last_modified_date_time : String?
  property categories : Array(String)?
  @[JSON::Field(key: "checklistItems")]
  property checklist_items : Array(JSON::Any)?
  @[JSON::Field(key: "completedDateTime")]
  property completed_date_time : DateTimeTimeZone?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "dueDateTime")]
  property due_date_time : DateTimeTimeZone?
  property extensions : Array(JSON::Any)?
  @[JSON::Field(key: "hasAttachments")]
  property has_attachments : Bool?
  property importance : Importance?
  @[JSON::Field(key: "isReminderOn")]
  property is_reminder_on : Bool?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "linkedResources")]
  property linked_resources : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property recurrence : PatternedRecurrence?
  @[JSON::Field(key: "reminderDateTime")]
  property reminder_date_time : DateTimeTimeZone?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : DateTimeTimeZone?
  property status : TaskStatus?
  property title : String?
end
