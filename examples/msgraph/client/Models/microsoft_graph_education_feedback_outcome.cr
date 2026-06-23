require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationFeedbackOutcome < EducationOutcome
  include Serde::Auto

  property feedback : EducationFeedback?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "publishedFeedback")]
  property published_feedback : EducationFeedback?
end
