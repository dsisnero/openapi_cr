require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationAssignmentGrade
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.educationAssignmentPointsGrade: microsoft.graph.educationAssignmentPointsGrade}

  @[JSON::Field(key: "gradedBy")]
  property graded_by : IdentitySet?
  @[JSON::Field(key: "gradedDateTime")]
  property graded_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
