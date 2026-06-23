require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphEducationAssignmentPointsGradeType < EducationAssignmentGradeType
  include Serde::Auto

  @[JSON::Field(key: "maxPoints")]
  property max_points : ReferenceNumeric?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
