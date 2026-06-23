require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationAssignmentResource < Entity
  include Serde::Auto

  @[JSON::Field(key: "distributeForStudentWork")]
  property distribute_for_student_work : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property resource : EducationResource?
end
