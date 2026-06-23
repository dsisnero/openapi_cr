require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWin32LobAppPowerShellScriptRule < Win32LobAppRule
  include Serde::Auto

  @[JSON::Field(key: "comparisonValue")]
  property comparison_value : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "enforceSignatureCheck")]
  property enforce_signature_check : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "operationType")]
  property operation_type : Win32LobAppPowerShellScriptRuleOperationType?
  property operator : Win32LobAppRuleOperator?
  @[JSON::Field(key: "runAs32Bit")]
  property run_as32_bit : Bool?
  @[JSON::Field(key: "runAsAccount")]
  property run_as_account : RunAsAccountType?
  @[JSON::Field(key: "scriptContent")]
  property script_content : String?
end
