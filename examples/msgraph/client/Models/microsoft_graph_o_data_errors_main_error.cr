require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphODataErrorsMainError
  include Serde::Auto

  property code : String?
  property details : Array(JSON::Any)?
  property innererror : InnerError?
  property message : String?
  property target : String?
end
