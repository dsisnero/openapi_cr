require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWin32LobAppRegistryRule < Win32LobAppRule
  include Serde::Auto

  @[JSON::Field(key: "check32BitOn64System")]
  property check32_bit_on64_system : Bool?
  @[JSON::Field(key: "comparisonValue")]
  property comparison_value : String?
  @[JSON::Field(key: "keyPath")]
  property key_path : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "operationType")]
  property operation_type : Win32LobAppRegistryRuleOperationType?
  property operator : Win32LobAppRuleOperator?
  @[JSON::Field(key: "valueName")]
  property value_name : String?
end
