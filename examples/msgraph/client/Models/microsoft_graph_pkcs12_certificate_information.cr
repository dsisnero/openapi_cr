require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPkcs12CertificateInformation
  include Serde::Auto

  @[JSON::Field(key: "isActive")]
  property is_active : Bool?
  @[JSON::Field(key: "notAfter")]
  property not_after : Int32?
  @[JSON::Field(key: "notBefore")]
  property not_before : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property thumbprint : String?
end
