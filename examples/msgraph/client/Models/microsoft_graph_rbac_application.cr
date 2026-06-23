require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRbacApplication < Entity
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "roleAssignmentScheduleInstances")]
  property role_assignment_schedule_instances : Array(JSON::Any)?
  @[JSON::Field(key: "roleAssignmentScheduleRequests")]
  property role_assignment_schedule_requests : Array(JSON::Any)?
  @[JSON::Field(key: "roleAssignmentSchedules")]
  property role_assignment_schedules : Array(JSON::Any)?
  @[JSON::Field(key: "roleAssignments")]
  property role_assignments : Array(JSON::Any)?
  @[JSON::Field(key: "roleDefinitions")]
  property role_definitions : Array(JSON::Any)?
  @[JSON::Field(key: "roleEligibilityScheduleInstances")]
  property role_eligibility_schedule_instances : Array(JSON::Any)?
  @[JSON::Field(key: "roleEligibilityScheduleRequests")]
  property role_eligibility_schedule_requests : Array(JSON::Any)?
  @[JSON::Field(key: "roleEligibilitySchedules")]
  property role_eligibility_schedules : Array(JSON::Any)?
end
