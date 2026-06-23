require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsDeviceADAccount < WindowsDeviceAccount
  include Serde::Auto

  @[JSON::Field(key: "domainName")]
  property domain_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "userName")]
  property user_name : String?
end
