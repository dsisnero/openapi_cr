require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphThreatAssessmentRequestSource
  include Serde::Auto

end
