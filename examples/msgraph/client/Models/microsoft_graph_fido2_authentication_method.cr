require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphFido2AuthenticationMethod < AuthenticationMethod
  include Serde::Auto

  @[JSON::Field(key: "aaGuid")]
  property aa_guid : String?
  @[JSON::Field(key: "attestationCertificates")]
  property attestation_certificates : Array(String)?
  @[JSON::Field(key: "attestationLevel")]
  property attestation_level : AttestationLevel?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property model : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
