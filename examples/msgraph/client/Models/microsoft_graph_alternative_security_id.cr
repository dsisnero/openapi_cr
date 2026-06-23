require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAlternativeSecurityId
  include Serde::Auto

  @[JSON::Field(key: "identityProvider")]
  property identity_provider : String?
  property key : Bytes?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property type : Int32?
end
