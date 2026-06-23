require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosiPadOSWebClip < MobileApp
  include Serde::Auto

  @[JSON::Field(key: "appUrl")]
  property app_url : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "useManagedBrowser")]
  property use_managed_browser : Bool?
end
