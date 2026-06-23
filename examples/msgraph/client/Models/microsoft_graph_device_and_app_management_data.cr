require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceAndAppManagementData
  include Serde::Auto

  property content : Bytes?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
