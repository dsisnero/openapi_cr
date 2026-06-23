require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamsAsyncOperation < Entity
  include Serde::Auto

  @[JSON::Field(key: "attemptsCount")]
  property attempts_count : Int32?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property error : OperationError?
  @[JSON::Field(key: "lastActionDateTime")]
  property last_action_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "operationType")]
  property operation_type : TeamsAsyncOperationType?
  property status : TeamsAsyncOperationStatus?
  @[JSON::Field(key: "targetResourceId")]
  property target_resource_id : String?
  @[JSON::Field(key: "targetResourceLocation")]
  property target_resource_location : String?
end
