require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphScheduleEntity
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.openShiftItem: microsoft.graph.openShiftItem, #microsoft.graph.shiftItem: microsoft.graph.shiftItem, #microsoft.graph.timeOffItem: microsoft.graph.timeOffItem}

  @[JSON::Field(key: "endDateTime")]
  property end_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
  property theme : ScheduleEntityTheme?
end
