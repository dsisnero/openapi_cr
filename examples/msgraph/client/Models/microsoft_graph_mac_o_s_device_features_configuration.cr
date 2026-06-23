require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMacOSDeviceFeaturesConfiguration < AppleDeviceFeaturesConfigurationBase
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
