require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphInternetSiteSecurityLevel
  include Serde::Auto

end
