require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOnlineMeetingPresenters
  include Serde::Auto

end
