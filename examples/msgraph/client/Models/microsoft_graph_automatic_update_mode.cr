require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAutomaticUpdateMode
  include Serde::Auto

end
