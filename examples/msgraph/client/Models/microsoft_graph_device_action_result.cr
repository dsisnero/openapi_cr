require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceActionResult
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.deleteUserFromSharedAppleDeviceActionResult: microsoft.graph.deleteUserFromSharedAppleDeviceActionResult, #microsoft.graph.locateDeviceActionResult: microsoft.graph.locateDeviceActionResult, #microsoft.graph.remoteLockActionResult: microsoft.graph.remoteLockActionResult, #microsoft.graph.resetPasscodeActionResult: microsoft.graph.resetPasscodeActionResult, #microsoft.graph.windowsDefenderScanActionResult: microsoft.graph.windowsDefenderScanActionResult}

  @[JSON::Field(key: "actionName")]
  property action_name : String?
  @[JSON::Field(key: "actionState")]
  property action_state : ActionState?
  @[JSON::Field(key: "lastUpdatedDateTime")]
  property last_updated_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
end
