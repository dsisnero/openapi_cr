require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphThreatExpectedAssessment
  include Serde::Auto

end
