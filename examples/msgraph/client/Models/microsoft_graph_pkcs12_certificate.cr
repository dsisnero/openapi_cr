require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPkcs12Certificate < ApiAuthenticationConfigurationBase
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property password : String?
  @[JSON::Field(key: "pkcs12Value")]
  property pkcs12_value : String?
end
