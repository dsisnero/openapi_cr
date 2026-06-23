require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphFileAssessmentRequest < ThreatAssessmentRequest
  include Serde::Auto

  @[JSON::Field(key: "contentData")]
  property content_data : String?
  @[JSON::Field(key: "fileName")]
  property file_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
