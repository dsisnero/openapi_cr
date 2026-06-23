require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationRubric < Entity
  include Serde::Auto

  @[JSON::Field(key: "createdBy")]
  property created_by : IdentitySet?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property description : EducationItemBody?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property grading : EducationAssignmentGradeType?
  @[JSON::Field(key: "lastModifiedBy")]
  property last_modified_by : IdentitySet?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  property levels : RubricLevel?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property qualities : RubricQuality?
end
