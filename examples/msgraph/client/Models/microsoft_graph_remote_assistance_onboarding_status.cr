require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRemoteAssistanceOnboardingStatus
  include Serde::Auto

end
