require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosHomeScreenApp < IosHomeScreenItem
  include Serde::Auto

  @[JSON::Field(key: "bundleID")]
  property bundle_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
