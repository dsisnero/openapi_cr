require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphFederatedIdpMfaBehavior
  include Serde::Auto

end
