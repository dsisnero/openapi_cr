require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWin32LobAppMsiInformation
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "packageType")]
  property package_type : Win32LobAppMsiPackageType?
  @[JSON::Field(key: "productCode")]
  property product_code : String?
  @[JSON::Field(key: "productName")]
  property product_name : String?
  @[JSON::Field(key: "productVersion")]
  property product_version : String?
  property publisher : String?
  @[JSON::Field(key: "requiresReboot")]
  property requires_reboot : Bool?
  @[JSON::Field(key: "upgradeCode")]
  property upgrade_code : String?
end
