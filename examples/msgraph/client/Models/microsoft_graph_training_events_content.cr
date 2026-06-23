require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTrainingEventsContent
  include Serde::Auto

  @[JSON::Field(key: "assignedTrainingsInfos")]
  property assigned_trainings_infos : AssignedTrainingInfo?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "trainingsAssignedUserCount")]
  property trainings_assigned_user_count : Int32?
end
