require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUserTrainingStatusInfo
  include Serde::Auto

  @[JSON::Field(key: "assignedDateTime")]
  property assigned_date_time : String?
  @[JSON::Field(key: "completionDateTime")]
  property completion_date_time : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "trainingStatus")]
  property training_status : TrainingStatus?
end
