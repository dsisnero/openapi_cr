require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRequest < Entity
  include Serde::Auto

  @[JSON::Field(key: "approvalId")]
  property approval_id : String?
  @[JSON::Field(key: "completedDateTime")]
  property completed_date_time : String?
  @[JSON::Field(key: "createdBy")]
  property created_by : IdentitySet?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "customData")]
  property custom_data : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property status : String?
end
