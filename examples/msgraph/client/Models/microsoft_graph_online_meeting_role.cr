require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOnlineMeetingRole
  include Serde::Auto

end
