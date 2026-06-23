require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSamlOrWsFedProvider < IdentityProviderBase
  include Serde::Auto

  @[JSON::Field(key: "issuerUri")]
  property issuer_uri : String?
  @[JSON::Field(key: "metadataExchangeUri")]
  property metadata_exchange_uri : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "passiveSignInUri")]
  property passive_sign_in_uri : String?
  @[JSON::Field(key: "preferredAuthenticationProtocol")]
  property preferred_authentication_protocol : AuthenticationProtocol?
  @[JSON::Field(key: "signingCertificate")]
  property signing_certificate : String?
end
