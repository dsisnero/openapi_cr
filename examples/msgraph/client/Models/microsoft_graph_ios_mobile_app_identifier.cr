require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosMobileAppIdentifier < MobileAppIdentifier
  include Serde::Auto

  @[JSON::Field(key: "bundleId")]
  property bundle_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
