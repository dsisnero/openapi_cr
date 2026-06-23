require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUpdateWindowsDeviceAccountActionParameter
  include Serde::Auto

  @[JSON::Field(key: "calendarSyncEnabled")]
  property calendar_sync_enabled : Bool?
  @[JSON::Field(key: "deviceAccount")]
  property device_account : WindowsDeviceAccount?
  @[JSON::Field(key: "deviceAccountEmail")]
  property device_account_email : String?
  @[JSON::Field(key: "exchangeServer")]
  property exchange_server : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "passwordRotationEnabled")]
  property password_rotation_enabled : Bool?
  @[JSON::Field(key: "sessionInitiationProtocalAddress")]
  property session_initiation_protocal_address : String?
end
