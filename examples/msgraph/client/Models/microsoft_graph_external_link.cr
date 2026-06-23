require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphExternalLink
  include Serde::Auto

  property href : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
