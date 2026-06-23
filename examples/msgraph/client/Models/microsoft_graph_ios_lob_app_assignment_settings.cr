require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosLobAppAssignmentSettings < MobileAppAssignmentSettings
  include Serde::Auto

  @[JSON::Field(key: "isRemovable")]
  property is_removable : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "uninstallOnDeviceRemoval")]
  property uninstall_on_device_removal : Bool?
  @[JSON::Field(key: "vpnConfigurationId")]
  property vpn_configuration_id : String?
end
