require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationFeedbackResourceOutcome < EducationOutcome
  include Serde::Auto

  @[JSON::Field(key: "feedbackResource")]
  property feedback_resource : EducationResource?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "resourceStatus")]
  property resource_status : EducationFeedbackResourceOutcomeStatus?
end
