require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphContentTypeOrder
  include Serde::Auto

  property default : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property position : Int32?
end
