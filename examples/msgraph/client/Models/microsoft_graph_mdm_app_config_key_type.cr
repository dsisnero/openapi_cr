require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMdmAppConfigKeyType
  include Serde::Auto

end
