require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSchedule < Entity
  include Serde::Auto

  property enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "offerShiftRequests")]
  property offer_shift_requests : Array(JSON::Any)?
  @[JSON::Field(key: "offerShiftRequestsEnabled")]
  property offer_shift_requests_enabled : Bool?
  @[JSON::Field(key: "openShiftChangeRequests")]
  property open_shift_change_requests : Array(JSON::Any)?
  @[JSON::Field(key: "openShifts")]
  property open_shifts : Array(JSON::Any)?
  @[JSON::Field(key: "openShiftsEnabled")]
  property open_shifts_enabled : Bool?
  @[JSON::Field(key: "provisionStatus")]
  property provision_status : OperationStatus?
  @[JSON::Field(key: "provisionStatusCode")]
  property provision_status_code : String?
  @[JSON::Field(key: "schedulingGroups")]
  property scheduling_groups : Array(JSON::Any)?
  property shifts : Array(JSON::Any)?
  @[JSON::Field(key: "swapShiftsChangeRequests")]
  property swap_shifts_change_requests : Array(JSON::Any)?
  @[JSON::Field(key: "swapShiftsRequestsEnabled")]
  property swap_shifts_requests_enabled : Bool?
  @[JSON::Field(key: "timeClockEnabled")]
  property time_clock_enabled : Bool?
  @[JSON::Field(key: "timeOffReasons")]
  property time_off_reasons : Array(JSON::Any)?
  @[JSON::Field(key: "timeOffRequests")]
  property time_off_requests : Array(JSON::Any)?
  @[JSON::Field(key: "timeOffRequestsEnabled")]
  property time_off_requests_enabled : Bool?
  @[JSON::Field(key: "timeZone")]
  property time_zone : String?
  @[JSON::Field(key: "timesOff")]
  property times_off : Array(JSON::Any)?
  @[JSON::Field(key: "workforceIntegrationIds")]
  property workforce_integration_ids : Array(String)?
end
