require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSystemFacet
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
