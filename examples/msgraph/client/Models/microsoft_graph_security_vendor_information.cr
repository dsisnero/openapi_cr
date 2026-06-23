require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityVendorInformation
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property provider : String?
  @[JSON::Field(key: "providerVersion")]
  property provider_version : String?
  @[JSON::Field(key: "subProvider")]
  property sub_provider : String?
  property vendor : String?
end
