require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPresence < Entity
  include Serde::Auto

  property activity : String?
  property availability : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
