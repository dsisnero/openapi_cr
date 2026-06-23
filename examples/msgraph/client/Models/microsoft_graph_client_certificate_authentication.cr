require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphClientCertificateAuthentication < ApiAuthenticationConfigurationBase
  include Serde::Auto

  @[JSON::Field(key: "certificateList")]
  property certificate_list : Pkcs12CertificateInformation?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
