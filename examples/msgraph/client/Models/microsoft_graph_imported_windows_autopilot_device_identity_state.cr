require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphImportedWindowsAutopilotDeviceIdentityState
  include Serde::Auto

  @[JSON::Field(key: "deviceErrorCode")]
  property device_error_code : Int32?
  @[JSON::Field(key: "deviceErrorName")]
  property device_error_name : String?
  @[JSON::Field(key: "deviceImportStatus")]
  property device_import_status : ImportedWindowsAutopilotDeviceIdentityImportStatus?
  @[JSON::Field(key: "deviceRegistrationId")]
  property device_registration_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
