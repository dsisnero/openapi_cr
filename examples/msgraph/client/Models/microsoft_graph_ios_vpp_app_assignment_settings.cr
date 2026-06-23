require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosVppAppAssignmentSettings < MobileAppAssignmentSettings
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "useDeviceLicensing")]
  property use_device_licensing : Bool?
  @[JSON::Field(key: "vpnConfigurationId")]
  property vpn_configuration_id : String?
end
