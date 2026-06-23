require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBookingSchedulingPolicy
  include Serde::Auto

  @[JSON::Field(key: "allowStaffSelection")]
  property allow_staff_selection : Bool?
  @[JSON::Field(key: "maximumAdvance")]
  property maximum_advance : String?
  @[JSON::Field(key: "minimumLeadTime")]
  property minimum_lead_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "sendConfirmationsToOwner")]
  property send_confirmations_to_owner : Bool?
  @[JSON::Field(key: "timeSlotInterval")]
  property time_slot_interval : String?
end
