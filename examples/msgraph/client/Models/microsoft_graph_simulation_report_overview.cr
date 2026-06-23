require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSimulationReportOverview
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "recommendedActions")]
  property recommended_actions : RecommendedAction?
  @[JSON::Field(key: "resolvedTargetsCount")]
  property resolved_targets_count : Int32?
  @[JSON::Field(key: "simulationEventsContent")]
  property simulation_events_content : SimulationEventsContent?
  @[JSON::Field(key: "trainingEventsContent")]
  property training_events_content : TrainingEventsContent?
end
