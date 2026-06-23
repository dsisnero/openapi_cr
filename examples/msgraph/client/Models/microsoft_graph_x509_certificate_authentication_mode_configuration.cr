require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphX509CertificateAuthenticationModeConfiguration
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property rules : X509CertificateRule?
  @[JSON::Field(key: "x509CertificateAuthenticationDefaultMode")]
  property x509_certificate_authentication_default_mode : X509CertificateAuthenticationMode?
end
