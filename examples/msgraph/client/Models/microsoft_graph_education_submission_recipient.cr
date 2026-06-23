require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationSubmissionRecipient
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.educationSubmissionIndividualRecipient: microsoft.graph.educationSubmissionIndividualRecipient}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
