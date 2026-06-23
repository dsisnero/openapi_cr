require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceInstallState < Entity
  include Serde::Auto

  @[JSON::Field(key: "deviceId")]
  property device_id : String?
  @[JSON::Field(key: "deviceName")]
  property device_name : String?
  @[JSON::Field(key: "errorCode")]
  property error_code : String?
  @[JSON::Field(key: "installState")]
  property install_state : InstallState?
  @[JSON::Field(key: "lastSyncDateTime")]
  property last_sync_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "osDescription")]
  property os_description : String?
  @[JSON::Field(key: "osVersion")]
  property os_version : String?
  @[JSON::Field(key: "userName")]
  property user_name : String?
end
