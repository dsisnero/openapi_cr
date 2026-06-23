require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphScheduleChangeRequest < ChangeTrackedEntity
  include Serde::Auto

  @[JSON::Field(key: "assignedTo")]
  property assigned_to : ScheduleChangeRequestActor?
  @[JSON::Field(key: "managerActionDateTime")]
  property manager_action_date_time : String?
  @[JSON::Field(key: "managerActionMessage")]
  property manager_action_message : String?
  @[JSON::Field(key: "managerUserId")]
  property manager_user_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "senderDateTime")]
  property sender_date_time : String?
  @[JSON::Field(key: "senderMessage")]
  property sender_message : String?
  @[JSON::Field(key: "senderUserId")]
  property sender_user_id : String?
  property state : ScheduleChangeState?
end
