require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurity < Entity
  include Serde::Auto

  property alerts : Array(JSON::Any)?
  property alerts_v2 : Array(JSON::Any)?
  @[JSON::Field(key: "attackSimulation")]
  property attack_simulation : AttackSimulationRoot?
  property cases : CasesRoot?
  property incidents : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "secureScoreControlProfiles")]
  property secure_score_control_profiles : Array(JSON::Any)?
  @[JSON::Field(key: "secureScores")]
  property secure_scores : Array(JSON::Any)?
end
