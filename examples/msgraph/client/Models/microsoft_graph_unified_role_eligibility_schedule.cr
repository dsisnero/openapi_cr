require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUnifiedRoleEligibilitySchedule < UnifiedRoleScheduleBase
  include Serde::Auto

  @[JSON::Field(key: "memberType")]
  property member_type : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "scheduleInfo")]
  property schedule_info : RequestSchedule?
end
