require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphFido2AuthenticationMethodConfiguration < AuthenticationMethodConfiguration
  include Serde::Auto

  @[JSON::Field(key: "includeTargets")]
  property include_targets : Array(JSON::Any)?
  @[JSON::Field(key: "isAttestationEnforced")]
  property is_attestation_enforced : Bool?
  @[JSON::Field(key: "isSelfServiceRegistrationAllowed")]
  property is_self_service_registration_allowed : Bool?
  @[JSON::Field(key: "keyRestrictions")]
  property key_restrictions : Fido2KeyRestrictions?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
