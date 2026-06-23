require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAppLockerApplicationControlType
  include Serde::Auto

end
