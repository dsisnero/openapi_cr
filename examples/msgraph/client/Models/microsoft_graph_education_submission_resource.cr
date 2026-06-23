require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationSubmissionResource < Entity
  include Serde::Auto

  @[JSON::Field(key: "assignmentResourceUrl")]
  property assignment_resource_url : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property resource : EducationResource?
end
