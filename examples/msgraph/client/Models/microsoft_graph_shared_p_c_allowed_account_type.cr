require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSharedPCAllowedAccountType
  include Serde::Auto

end
