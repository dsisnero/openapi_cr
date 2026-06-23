require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTimeSlot
  include Serde::Auto

  @[JSON::Field(key: "end")]
  property end_escaped : DateTimeTimeZone?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property start : DateTimeTimeZone?
end
