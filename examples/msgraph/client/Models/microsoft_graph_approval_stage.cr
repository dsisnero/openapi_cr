require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphApprovalStage < Entity
  include Serde::Auto

  @[JSON::Field(key: "assignedToMe")]
  property assigned_to_me : Bool?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property justification : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "reviewResult")]
  property review_result : String?
  @[JSON::Field(key: "reviewedBy")]
  property reviewed_by : Identity?
  @[JSON::Field(key: "reviewedDateTime")]
  property reviewed_date_time : String?
  property status : String?
end
