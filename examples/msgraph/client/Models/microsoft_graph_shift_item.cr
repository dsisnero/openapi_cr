require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphShiftItem < ScheduleEntity
  include Serde::Auto

  property activities : ShiftActivity?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property notes : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
