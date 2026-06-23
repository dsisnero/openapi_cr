require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMacOSMicrosoftEdgeApp < MobileApp
  include Serde::Auto

  property channel : MicrosoftEdgeChannel?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
