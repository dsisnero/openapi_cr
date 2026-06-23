require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEntitlementManagementSchedule
  include Serde::Auto

  property expiration : ExpirationPattern?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property recurrence : PatternedRecurrence?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
end
