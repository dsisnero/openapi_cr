require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeleteUserFromSharedAppleDeviceActionResult < DeviceActionResult
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "userPrincipalName")]
  property user_principal_name : String?
end
