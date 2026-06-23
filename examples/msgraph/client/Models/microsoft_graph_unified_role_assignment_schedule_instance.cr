require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUnifiedRoleAssignmentScheduleInstance < UnifiedRoleScheduleInstanceBase
  include Serde::Auto

  @[JSON::Field(key: "activatedUsing")]
  property activated_using : UnifiedRoleEligibilityScheduleInstance?
  @[JSON::Field(key: "assignmentType")]
  property assignment_type : String?
  @[JSON::Field(key: "endDateTime")]
  property end_date_time : String?
  @[JSON::Field(key: "memberType")]
  property member_type : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "roleAssignmentOriginId")]
  property role_assignment_origin_id : String?
  @[JSON::Field(key: "roleAssignmentScheduleId")]
  property role_assignment_schedule_id : String?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
end
