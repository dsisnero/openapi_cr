require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphInformationProtection
  include Serde::Auto

  property bitlocker : Bitlocker?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "threatAssessmentRequests")]
  property threat_assessment_requests : Array(JSON::Any)?
end
