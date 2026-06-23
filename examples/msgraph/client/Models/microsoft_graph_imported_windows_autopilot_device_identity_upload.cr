require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphImportedWindowsAutopilotDeviceIdentityUpload < Entity
  include Serde::Auto

  @[JSON::Field(key: "createdDateTimeUtc")]
  property created_date_time_utc : String?
  @[JSON::Field(key: "deviceIdentities")]
  property device_identities : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property status : ImportedWindowsAutopilotDeviceIdentityUploadStatus?
end
