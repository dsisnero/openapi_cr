require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationAssignmentIndividualRecipient < EducationAssignmentRecipient
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property recipients : Array(String)?
end
