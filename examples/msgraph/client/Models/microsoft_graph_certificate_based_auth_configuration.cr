require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCertificateBasedAuthConfiguration < Entity
  include Serde::Auto

  @[JSON::Field(key: "certificateAuthorities")]
  property certificate_authorities : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
