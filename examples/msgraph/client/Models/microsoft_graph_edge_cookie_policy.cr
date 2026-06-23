require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEdgeCookiePolicy
  include Serde::Auto

end
