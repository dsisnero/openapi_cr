require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAttackSimulationSimulationUserCoverage
  include Serde::Auto

  @[JSON::Field(key: "attackSimulationUser")]
  property attack_simulation_user : AttackSimulationUser?
  @[JSON::Field(key: "clickCount")]
  property click_count : Int32?
  @[JSON::Field(key: "compromisedCount")]
  property compromised_count : Int32?
  @[JSON::Field(key: "latestSimulationDateTime")]
  property latest_simulation_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "simulationCount")]
  property simulation_count : Int32?
end
