require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsInformationProtectionApp
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.windowsInformationProtectionDesktopApp: microsoft.graph.windowsInformationProtectionDesktopApp, #microsoft.graph.windowsInformationProtectionStoreApp: microsoft.graph.windowsInformationProtectionStoreApp}

  property denied : Bool?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "productName")]
  property product_name : String?
  @[JSON::Field(key: "publisherName")]
  property publisher_name : String?
end
