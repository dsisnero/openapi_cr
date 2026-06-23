require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDefenderMonitorFileActivity
  include Serde::Auto

end
