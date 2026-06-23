require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOptionalClaims
  include Serde::Auto

  @[JSON::Field(key: "accessToken")]
  property access_token : OptionalClaim?
  @[JSON::Field(key: "idToken")]
  property id_token : OptionalClaim?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "saml2Token")]
  property saml2_token : OptionalClaim?
end
