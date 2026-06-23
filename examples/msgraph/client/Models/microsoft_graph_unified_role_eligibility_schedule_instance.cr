require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUnifiedRoleEligibilityScheduleInstance < UnifiedRoleScheduleInstanceBase
  include Serde::Auto

  @[JSON::Field(key: "endDateTime")]
  property end_date_time : String?
  @[JSON::Field(key: "memberType")]
  property member_type : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "roleEligibilityScheduleId")]
  property role_eligibility_schedule_id : String?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
end
