require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphExternalConnectorsConnectionState
  include Serde::Auto

end
