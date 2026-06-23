require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindows10NetworkProxyServer
  include Serde::Auto

  property address : String?
  property exceptions : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "useForLocalAddresses")]
  property use_for_local_addresses : Bool?
end
