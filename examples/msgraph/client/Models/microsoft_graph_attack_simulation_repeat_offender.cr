require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAttackSimulationRepeatOffender
  include Serde::Auto

  @[JSON::Field(key: "attackSimulationUser")]
  property attack_simulation_user : AttackSimulationUser?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "repeatOffenceCount")]
  property repeat_offence_count : Int32?
end
