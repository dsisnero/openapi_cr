require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMacOsLobAppAssignmentSettings < MobileAppAssignmentSettings
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "uninstallOnDeviceRemoval")]
  property uninstall_on_device_removal : Bool?
end
