require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSimulationReport
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property overview : SimulationReportOverview?
  @[JSON::Field(key: "simulationUsers")]
  property simulation_users : UserSimulationDetails?
end
