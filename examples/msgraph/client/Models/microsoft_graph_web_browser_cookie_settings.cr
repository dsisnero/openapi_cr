require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWebBrowserCookieSettings
  include Serde::Auto

end
