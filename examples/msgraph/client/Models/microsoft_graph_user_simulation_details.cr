require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUserSimulationDetails
  include Serde::Auto

  @[JSON::Field(key: "assignedTrainingsCount")]
  property assigned_trainings_count : Int32?
  @[JSON::Field(key: "completedTrainingsCount")]
  property completed_trainings_count : Int32?
  @[JSON::Field(key: "compromisedDateTime")]
  property compromised_date_time : String?
  @[JSON::Field(key: "inProgressTrainingsCount")]
  property in_progress_trainings_count : Int32?
  @[JSON::Field(key: "isCompromised")]
  property is_compromised : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "reportedPhishDateTime")]
  property reported_phish_date_time : String?
  @[JSON::Field(key: "simulationEvents")]
  property simulation_events : UserSimulationEventInfo?
  @[JSON::Field(key: "simulationUser")]
  property simulation_user : AttackSimulationUser?
  @[JSON::Field(key: "trainingEvents")]
  property training_events : UserTrainingEventInfo?
end
