require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWin32LobAppProductCodeRule < Win32LobAppRule
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "productCode")]
  property product_code : String?
  @[JSON::Field(key: "productVersion")]
  property product_version : String?
  @[JSON::Field(key: "productVersionOperator")]
  property product_version_operator : Win32LobAppRuleOperator?
end
