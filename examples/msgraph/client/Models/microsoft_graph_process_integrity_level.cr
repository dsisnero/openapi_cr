require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphProcessIntegrityLevel
  include Serde::Auto

end
