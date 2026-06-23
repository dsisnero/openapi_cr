require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationPointsOutcome < EducationOutcome
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property points : EducationAssignmentPointsGrade?
  @[JSON::Field(key: "publishedPoints")]
  property published_points : EducationAssignmentPointsGrade?
end
