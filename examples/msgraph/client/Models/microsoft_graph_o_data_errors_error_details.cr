require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphODataErrorsErrorDetails
  include Serde::Auto

  property code : String?
  property message : String?
  property target : String?
end
