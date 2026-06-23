require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphX509CertificateUserBinding
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property priority : Int32?
  @[JSON::Field(key: "userProperty")]
  property user_property : String?
  @[JSON::Field(key: "x509CertificateField")]
  property x509_certificate_field : String?
end
