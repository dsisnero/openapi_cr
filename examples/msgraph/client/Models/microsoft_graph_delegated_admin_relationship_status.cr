require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDelegatedAdminRelationshipStatus
  include Serde::Auto

end
