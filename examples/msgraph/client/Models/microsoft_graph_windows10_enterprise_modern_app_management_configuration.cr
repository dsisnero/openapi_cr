require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindows10EnterpriseModernAppManagementConfiguration < DeviceConfiguration
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "uninstallBuiltInApps")]
  property uninstall_built_in_apps : Bool?
end
