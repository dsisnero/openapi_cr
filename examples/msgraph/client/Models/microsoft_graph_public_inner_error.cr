require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPublicInnerError
  include Serde::Auto

  property code : String?
  property details : PublicErrorDetail?
  property message : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property target : String?
end
