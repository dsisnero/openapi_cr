require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAuditEvent < Entity
  include Serde::Auto

  property activity : String?
  @[JSON::Field(key: "activityDateTime")]
  property activity_date_time : String?
  @[JSON::Field(key: "activityOperationType")]
  property activity_operation_type : String?
  @[JSON::Field(key: "activityResult")]
  property activity_result : String?
  @[JSON::Field(key: "activityType")]
  property activity_type : String?
  property actor : AuditActor?
  property category : String?
  @[JSON::Field(key: "componentName")]
  property component_name : String?
  @[JSON::Field(key: "correlationId")]
  property correlation_id : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property resources : AuditResource?
end
