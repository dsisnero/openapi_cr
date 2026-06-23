require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDataPolicyOperationStatus
  include Serde::Auto

end
