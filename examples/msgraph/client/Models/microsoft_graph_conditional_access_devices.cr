require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConditionalAccessDevices
  include Serde::Auto

  @[JSON::Field(key: "deviceFilter")]
  property device_filter : ConditionalAccessFilter?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
