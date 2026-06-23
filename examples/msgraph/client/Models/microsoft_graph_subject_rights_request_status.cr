require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSubjectRightsRequestStatus
  include Serde::Auto

end
