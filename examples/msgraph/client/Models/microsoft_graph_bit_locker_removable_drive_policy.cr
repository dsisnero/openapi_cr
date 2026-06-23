require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBitLockerRemovableDrivePolicy
  include Serde::Auto

  @[JSON::Field(key: "blockCrossOrganizationWriteAccess")]
  property block_cross_organization_write_access : Bool?
  @[JSON::Field(key: "encryptionMethod")]
  property encryption_method : BitLockerEncryptionMethod?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "requireEncryptionForWriteAccess")]
  property require_encryption_for_write_access : Bool?
end
