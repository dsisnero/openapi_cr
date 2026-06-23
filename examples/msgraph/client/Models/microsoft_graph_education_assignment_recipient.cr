require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationAssignmentRecipient
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.educationAssignmentClassRecipient: microsoft.graph.educationAssignmentClassRecipient, #microsoft.graph.educationAssignmentGroupRecipient: microsoft.graph.educationAssignmentGroupRecipient, #microsoft.graph.educationAssignmentIndividualRecipient: microsoft.graph.educationAssignmentIndividualRecipient}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
