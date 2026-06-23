require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphProfilePhoto < Entity
  include Serde::Auto

  property height : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property width : Int32?
end
