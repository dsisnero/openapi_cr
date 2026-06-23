require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTimeConstraint
  include Serde::Auto

  @[JSON::Field(key: "activityDomain")]
  property activity_domain : ActivityDomain?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "timeSlots")]
  property time_slots : TimeSlot?
end
