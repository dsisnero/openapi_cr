require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDefenderPromptForSampleSubmission
  include Serde::Auto

end
