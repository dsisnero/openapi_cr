require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUnifiedRoleAssignmentScheduleRequest < Request
  include Serde::Auto

  property action : UnifiedRoleScheduleRequestActions?
  @[JSON::Field(key: "activatedUsing")]
  property activated_using : UnifiedRoleEligibilitySchedule?
  @[JSON::Field(key: "appScope")]
  property app_scope : AppScope?
  @[JSON::Field(key: "appScopeId")]
  property app_scope_id : String?
  @[JSON::Field(key: "directoryScope")]
  property directory_scope : DirectoryObject?
  @[JSON::Field(key: "directoryScopeId")]
  property directory_scope_id : String?
  @[JSON::Field(key: "isValidationOnly")]
  property is_validation_only : Bool?
  property justification : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property principal : DirectoryObject?
  @[JSON::Field(key: "principalId")]
  property principal_id : String?
  @[JSON::Field(key: "roleDefinition")]
  property role_definition : UnifiedRoleDefinition?
  @[JSON::Field(key: "roleDefinitionId")]
  property role_definition_id : String?
  @[JSON::Field(key: "scheduleInfo")]
  property schedule_info : RequestSchedule?
  @[JSON::Field(key: "targetSchedule")]
  property target_schedule : UnifiedRoleAssignmentSchedule?
  @[JSON::Field(key: "targetScheduleId")]
  property target_schedule_id : String?
  @[JSON::Field(key: "ticketInfo")]
  property ticket_info : TicketInfo?
end
