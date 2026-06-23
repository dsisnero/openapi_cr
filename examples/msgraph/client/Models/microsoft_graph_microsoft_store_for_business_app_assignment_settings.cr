require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMicrosoftStoreForBusinessAppAssignmentSettings < MobileAppAssignmentSettings
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "useDeviceContext")]
  property use_device_context : Bool?
end
