require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUnifiedRoleAssignmentSchedule < UnifiedRoleScheduleBase
  include Serde::Auto

  @[JSON::Field(key: "activatedUsing")]
  property activated_using : UnifiedRoleEligibilitySchedule?
  @[JSON::Field(key: "assignmentType")]
  property assignment_type : String?
  @[JSON::Field(key: "memberType")]
  property member_type : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "scheduleInfo")]
  property schedule_info : RequestSchedule?
end
