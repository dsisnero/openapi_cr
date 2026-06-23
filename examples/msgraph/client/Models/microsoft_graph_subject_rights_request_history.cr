require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSubjectRightsRequestHistory
  include Serde::Auto

  @[JSON::Field(key: "changedBy")]
  property changed_by : IdentitySet?
  @[JSON::Field(key: "eventDateTime")]
  property event_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property stage : SubjectRightsRequestStage?
  @[JSON::Field(key: "stageStatus")]
  property stage_status : SubjectRightsRequestStageStatus?
  property type : String?
end
