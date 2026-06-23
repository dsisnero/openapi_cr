require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConditionalAccessPolicyState
  include Serde::Auto

end
