require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUserInstallStateSummary < Entity
  include Serde::Auto

  @[JSON::Field(key: "deviceStates")]
  property device_states : Array(JSON::Any)?
  @[JSON::Field(key: "failedDeviceCount")]
  property failed_device_count : Int32?
  @[JSON::Field(key: "installedDeviceCount")]
  property installed_device_count : Int32?
  @[JSON::Field(key: "notInstalledDeviceCount")]
  property not_installed_device_count : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "userName")]
  property user_name : String?
end
