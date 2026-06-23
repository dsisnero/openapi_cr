require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSimulationAutomationRun < Entity
  include Serde::Auto

  @[JSON::Field(key: "endDateTime")]
  property end_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "simulationId")]
  property simulation_id : String?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
  property status : SimulationAutomationRunStatus?
end
