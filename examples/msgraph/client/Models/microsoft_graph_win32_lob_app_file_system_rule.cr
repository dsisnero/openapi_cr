require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWin32LobAppFileSystemRule < Win32LobAppRule
  include Serde::Auto

  @[JSON::Field(key: "check32BitOn64System")]
  property check32_bit_on64_system : Bool?
  @[JSON::Field(key: "comparisonValue")]
  property comparison_value : String?
  @[JSON::Field(key: "fileOrFolderName")]
  property file_or_folder_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "operationType")]
  property operation_type : Win32LobAppFileSystemOperationType?
  property operator : Win32LobAppRuleOperator?
  property path : String?
end
