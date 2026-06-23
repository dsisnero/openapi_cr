require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphImportedWindowsAutopilotDeviceIdentity < Entity
  include Serde::Auto

  @[JSON::Field(key: "assignedUserPrincipalName")]
  property assigned_user_principal_name : String?
  @[JSON::Field(key: "groupTag")]
  property group_tag : String?
  @[JSON::Field(key: "hardwareIdentifier")]
  property hardware_identifier : Bytes?
  @[JSON::Field(key: "importId")]
  property import_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "productKey")]
  property product_key : String?
  @[JSON::Field(key: "serialNumber")]
  property serial_number : String?
  property state : ImportedWindowsAutopilotDeviceIdentityState?
end
