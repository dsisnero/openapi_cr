require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphFido2KeyRestrictions
  include Serde::Auto

  @[JSON::Field(key: "aaGuids")]
  property aa_guids : Array(String)?
  @[JSON::Field(key: "enforcementType")]
  property enforcement_type : Fido2RestrictionEnforcementType?
  @[JSON::Field(key: "isEnforced")]
  property is_enforced : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
