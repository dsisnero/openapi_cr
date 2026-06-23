require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIosHomeScreenFolder < IosHomeScreenItem
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property pages : Array(JSON::Any)?
end
