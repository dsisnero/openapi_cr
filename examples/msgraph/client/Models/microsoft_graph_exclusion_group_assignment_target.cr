require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphExclusionGroupAssignmentTarget < GroupAssignmentTarget
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
