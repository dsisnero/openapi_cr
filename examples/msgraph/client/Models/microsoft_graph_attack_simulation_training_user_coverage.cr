require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAttackSimulationTrainingUserCoverage
  include Serde::Auto

  @[JSON::Field(key: "attackSimulationUser")]
  property attack_simulation_user : AttackSimulationUser?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "userTrainings")]
  property user_trainings : UserTrainingStatusInfo?
end
