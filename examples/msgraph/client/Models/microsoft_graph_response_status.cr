require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphResponseStatus
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property response : ResponseType?
  property time : String?
end
