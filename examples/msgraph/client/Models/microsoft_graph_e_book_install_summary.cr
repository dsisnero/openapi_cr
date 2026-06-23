require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEBookInstallSummary < Entity
  include Serde::Auto

  @[JSON::Field(key: "failedDeviceCount")]
  property failed_device_count : Int32?
  @[JSON::Field(key: "failedUserCount")]
  property failed_user_count : Int32?
  @[JSON::Field(key: "installedDeviceCount")]
  property installed_device_count : Int32?
  @[JSON::Field(key: "installedUserCount")]
  property installed_user_count : Int32?
  @[JSON::Field(key: "notInstalledDeviceCount")]
  property not_installed_device_count : Int32?
  @[JSON::Field(key: "notInstalledUserCount")]
  property not_installed_user_count : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
