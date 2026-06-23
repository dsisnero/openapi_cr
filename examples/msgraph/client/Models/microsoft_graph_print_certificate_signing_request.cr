require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrintCertificateSigningRequest
  include Serde::Auto

  property content : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "transportKey")]
  property transport_key : String?
end
