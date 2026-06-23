require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityCaseOperation < Entity
  include Serde::Auto

  property action : CaseAction?
  @[JSON::Field(key: "completedDateTime")]
  property completed_date_time : String?
  @[JSON::Field(key: "createdBy")]
  property created_by : IdentitySet?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "percentProgress")]
  property percent_progress : Int32?
  @[JSON::Field(key: "resultInfo")]
  property result_info : ResultInfo?
  property status : CaseOperationStatus?
end
