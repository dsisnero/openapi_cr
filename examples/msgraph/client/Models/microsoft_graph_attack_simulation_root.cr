require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAttackSimulationRoot < Entity
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "simulationAutomations")]
  property simulation_automations : Array(JSON::Any)?
  property simulations : Array(JSON::Any)?
end
