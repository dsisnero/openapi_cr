require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBookingStaffMember < BookingStaffMemberBase
  include Serde::Auto

  @[JSON::Field(key: "availabilityIsAffectedByPersonalCalendar")]
  property availability_is_affected_by_personal_calendar : Bool?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "emailAddress")]
  property email_address : String?
  @[JSON::Field(key: "isEmailNotificationEnabled")]
  property is_email_notification_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property role : BookingStaffRole?
  @[JSON::Field(key: "timeZone")]
  property time_zone : String?
  @[JSON::Field(key: "useBusinessHours")]
  property use_business_hours : Bool?
  @[JSON::Field(key: "workingHours")]
  property working_hours : BookingWorkHours?
end
