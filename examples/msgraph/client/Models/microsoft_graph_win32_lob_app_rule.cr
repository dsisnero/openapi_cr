require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWin32LobAppRule
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.win32LobAppFileSystemRule: microsoft.graph.win32LobAppFileSystemRule, #microsoft.graph.win32LobAppPowerShellScriptRule: microsoft.graph.win32LobAppPowerShellScriptRule, #microsoft.graph.win32LobAppProductCodeRule: microsoft.graph.win32LobAppProductCodeRule, #microsoft.graph.win32LobAppRegistryRule: microsoft.graph.win32LobAppRegistryRule}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "ruleType")]
  property rule_type : Win32LobAppRuleType?
end
