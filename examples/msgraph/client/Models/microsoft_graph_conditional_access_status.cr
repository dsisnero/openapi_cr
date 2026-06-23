require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConditionalAccessStatus
  include Serde::Auto

end
