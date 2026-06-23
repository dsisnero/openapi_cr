require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphResetPasscodeActionResult < DeviceActionResult
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property passcode : String?
end
