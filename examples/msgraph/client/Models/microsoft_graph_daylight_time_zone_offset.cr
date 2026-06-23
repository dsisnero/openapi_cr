require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDaylightTimeZoneOffset < StandardTimeZoneOffset
  include Serde::Auto

  @[JSON::Field(key: "daylightBias")]
  property daylight_bias : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
