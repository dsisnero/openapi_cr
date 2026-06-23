require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphODataErrorsODataError
  include Serde::Auto

  property error : MainError?
end
