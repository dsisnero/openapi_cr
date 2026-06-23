require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationAssignmentGradeType
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.educationAssignmentPointsGradeType: microsoft.graph.educationAssignmentPointsGradeType}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
