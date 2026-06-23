require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSubjectRightsRequestStageDetail
  include Serde::Auto

  property error : PublicError?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property stage : SubjectRightsRequestStage?
  property status : SubjectRightsRequestStageStatus?
end
