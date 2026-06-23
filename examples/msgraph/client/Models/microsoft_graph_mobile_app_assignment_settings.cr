require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMobileAppAssignmentSettings
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.iosLobAppAssignmentSettings: microsoft.graph.iosLobAppAssignmentSettings, #microsoft.graph.iosStoreAppAssignmentSettings: microsoft.graph.iosStoreAppAssignmentSettings, #microsoft.graph.iosVppAppAssignmentSettings: microsoft.graph.iosVppAppAssignmentSettings, #microsoft.graph.macOsLobAppAssignmentSettings: microsoft.graph.macOsLobAppAssignmentSettings, #microsoft.graph.microsoftStoreForBusinessAppAssignmentSettings: microsoft.graph.microsoftStoreForBusinessAppAssignmentSettings, #microsoft.graph.win32LobAppAssignmentSettings: microsoft.graph.win32LobAppAssignmentSettings, #microsoft.graph.windowsAppXAppAssignmentSettings: microsoft.graph.windowsAppXAppAssignmentSettings, #microsoft.graph.windowsUniversalAppXAppAssignmentSettings: microsoft.graph.windowsUniversalAppXAppAssignmentSettings}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
