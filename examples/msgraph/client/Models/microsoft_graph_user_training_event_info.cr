require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUserTrainingEventInfo
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "latestTrainingStatus")]
  property latest_training_status : TrainingStatus?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "trainingAssignedProperties")]
  property training_assigned_properties : UserTrainingContentEventInfo?
  @[JSON::Field(key: "trainingCompletedProperties")]
  property training_completed_properties : UserTrainingContentEventInfo?
  @[JSON::Field(key: "trainingUpdatedProperties")]
  property training_updated_properties : UserTrainingContentEventInfo?
end
