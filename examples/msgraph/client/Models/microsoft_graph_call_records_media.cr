require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCallRecordsMedia
  include Serde::Auto

  @[JSON::Field(key: "calleeDevice")]
  property callee_device : DeviceInfo?
  @[JSON::Field(key: "calleeNetwork")]
  property callee_network : NetworkInfo?
  @[JSON::Field(key: "callerDevice")]
  property caller_device : DeviceInfo?
  @[JSON::Field(key: "callerNetwork")]
  property caller_network : NetworkInfo?
  property label : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property streams : MediaStream?
end
