require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphLobbyBypassScope
  include Serde::Auto

end
