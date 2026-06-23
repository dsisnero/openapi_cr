require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBuiltInIdentityProvider < IdentityProviderBase
  include Serde::Auto

  @[JSON::Field(key: "identityProviderType")]
  property identity_provider_type : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
