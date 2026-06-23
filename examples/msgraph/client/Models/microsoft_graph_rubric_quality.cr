require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphRubricQuality
  include Serde::Auto

  property criteria : RubricCriterion?
  property description : EducationItemBody?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "qualityId")]
  property quality_id : String?
  property weight : ReferenceNumeric?
end
