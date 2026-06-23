require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDirectoryAudit < Entity
  include Serde::Auto

  @[JSON::Field(key: "activityDateTime")]
  property activity_date_time : String?
  @[JSON::Field(key: "activityDisplayName")]
  property activity_display_name : String?
  @[JSON::Field(key: "additionalDetails")]
  property additional_details : KeyValue?
  property category : String?
  @[JSON::Field(key: "correlationId")]
  property correlation_id : String?
  @[JSON::Field(key: "initiatedBy")]
  property initiated_by : AuditActivityInitiator?
  @[JSON::Field(key: "loggedByService")]
  property logged_by_service : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "operationType")]
  property operation_type : String?
  property result : OperationResult?
  @[JSON::Field(key: "resultReason")]
  property result_reason : String?
  @[JSON::Field(key: "targetResources")]
  property target_resources : TargetResource?
end
