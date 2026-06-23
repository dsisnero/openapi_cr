require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphEducationAssignmentPointsGrade < EducationAssignmentGrade
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property points : ReferenceNumeric?
end
