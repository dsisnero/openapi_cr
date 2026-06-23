require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAlteredQueryToken
  include Serde::Auto

  property length : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property offset : Int32?
  property suggestion : String?
end
