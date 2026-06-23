require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRedirectUriSettings
  include Serde::Auto

  property index : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property uri : String?
end
