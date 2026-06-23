require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphX509CertificateRule
  include Serde::Auto

  property identifier : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "x509CertificateAuthenticationMode")]
  property x509_certificate_authentication_mode : X509CertificateAuthenticationMode?
  @[JSON::Field(key: "x509CertificateRuleType")]
  property x509_certificate_rule_type : X509CertificateRuleType?
end
