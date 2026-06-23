require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRubricLevel
  include Serde::Auto

  property description : EducationItemBody?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property grading : EducationAssignmentGradeType?
  @[JSON::Field(key: "levelId")]
  property level_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
