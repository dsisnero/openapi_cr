require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphThreatAssessmentRequest < Entity
  include Serde::Auto

  property category : ThreatCategory?
  @[JSON::Field(key: "contentType")]
  property content_type : ThreatAssessmentContentType?
  @[JSON::Field(key: "createdBy")]
  property created_by : IdentitySet?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "expectedAssessment")]
  property expected_assessment : ThreatExpectedAssessment?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "requestSource")]
  property request_source : ThreatAssessmentRequestSource?
  property results : Array(JSON::Any)?
  property status : ThreatAssessmentStatus?
end
