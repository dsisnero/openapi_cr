require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUrlAssessmentRequest < ThreatAssessmentRequest
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property url : String?
end
