require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsDeviceAccount
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.windowsDeviceADAccount: microsoft.graph.windowsDeviceADAccount, #microsoft.graph.windowsDeviceAzureADAccount: microsoft.graph.windowsDeviceAzureADAccount}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property password : String?
end
