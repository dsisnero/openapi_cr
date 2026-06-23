require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphDataPolicyOperation < Entity
  include Serde::Auto

  @[JSON::Field(key: "completedDateTime")]
  property completed_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property progress : ReferenceNumeric?
  property status : DataPolicyOperationStatus?
  @[JSON::Field(key: "storageLocation")]
  property storage_location : String?
  @[JSON::Field(key: "submittedDateTime")]
  property submitted_date_time : String?
  @[JSON::Field(key: "userId")]
  property user_id : String?
end
