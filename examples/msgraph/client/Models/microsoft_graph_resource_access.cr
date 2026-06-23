require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphResourceAccess
  include Serde::Auto

  property id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property type : String?
end
