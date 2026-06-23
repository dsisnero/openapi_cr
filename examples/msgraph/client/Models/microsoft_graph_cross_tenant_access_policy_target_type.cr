require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCrossTenantAccessPolicyTargetType
  include Serde::Auto

end
