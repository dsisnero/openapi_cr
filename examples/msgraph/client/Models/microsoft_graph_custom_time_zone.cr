require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCustomTimeZone < TimeZoneBase
  include Serde::Auto

  property bias : Int32?
  @[JSON::Field(key: "daylightOffset")]
  property daylight_offset : DaylightTimeZoneOffset?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "standardOffset")]
  property standard_offset : StandardTimeZoneOffset?
end
