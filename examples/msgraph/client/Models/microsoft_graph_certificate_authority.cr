require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCertificateAuthority
  include Serde::Auto

  property certificate : Bytes?
  @[JSON::Field(key: "certificateRevocationListUrl")]
  property certificate_revocation_list_url : String?
  @[JSON::Field(key: "deltaCertificateRevocationListUrl")]
  property delta_certificate_revocation_list_url : String?
  @[JSON::Field(key: "isRootAuthority")]
  property is_root_authority : Bool?
  property issuer : String?
  @[JSON::Field(key: "issuerSki")]
  property issuer_ski : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
