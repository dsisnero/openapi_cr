require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphThreatAssessmentStatus
  include Serde::Auto

end
