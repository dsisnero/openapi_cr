require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSocialIdentityProvider < IdentityProviderBase
  include Serde::Auto

  @[JSON::Field(key: "clientId")]
  property client_id : String?
  @[JSON::Field(key: "clientSecret")]
  property client_secret : String?
  @[JSON::Field(key: "identityProviderType")]
  property identity_provider_type : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
