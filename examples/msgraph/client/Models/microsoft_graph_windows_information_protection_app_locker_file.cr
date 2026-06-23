require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsInformationProtectionAppLockerFile < Entity
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property file : Bytes?
  @[JSON::Field(key: "fileHash")]
  property file_hash : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property version : String?
end
