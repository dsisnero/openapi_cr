require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessReviewHistoryScheduleSettings
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property recurrence : PatternedRecurrence?
  @[JSON::Field(key: "reportRange")]
  property report_range : String?
end
