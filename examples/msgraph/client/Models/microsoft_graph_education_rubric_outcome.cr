require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationRubricOutcome < EducationOutcome
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "publishedRubricQualityFeedback")]
  property published_rubric_quality_feedback : RubricQualityFeedbackModel?
  @[JSON::Field(key: "publishedRubricQualitySelectedLevels")]
  property published_rubric_quality_selected_levels : RubricQualitySelectedColumnModel?
  @[JSON::Field(key: "rubricQualityFeedback")]
  property rubric_quality_feedback : RubricQualityFeedbackModel?
  @[JSON::Field(key: "rubricQualitySelectedLevels")]
  property rubric_quality_selected_levels : RubricQualitySelectedColumnModel?
end
