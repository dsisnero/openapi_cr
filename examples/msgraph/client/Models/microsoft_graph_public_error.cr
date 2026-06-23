require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPublicError
  include Serde::Auto

  property code : String?
  property details : PublicErrorDetail?
  @[JSON::Field(key: "innerError")]
  property inner_error : PublicInnerError?
  property message : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property target : String?
end
