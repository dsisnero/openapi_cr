require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAgreementAcceptanceState
  include Serde::Auto

end
