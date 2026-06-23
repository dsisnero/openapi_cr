require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCallRecordsTraceRouteHop
  include Serde::Auto

  @[JSON::Field(key: "hopCount")]
  property hop_count : Int32?
  @[JSON::Field(key: "ipAddress")]
  property ip_address : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "roundTripTime")]
  property round_trip_time : String?
end
