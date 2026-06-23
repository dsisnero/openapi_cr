require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWelcomeScreenMeetingInformation
  include Serde::Auto

end
