require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphVppTokenSyncStatus
  include Serde::Auto

end
