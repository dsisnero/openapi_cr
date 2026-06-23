require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationSubmissionStatus
  include Serde::Auto

end
