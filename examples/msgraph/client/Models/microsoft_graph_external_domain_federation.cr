require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphExternalDomainFederation < IdentitySource
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "domainName")]
  property domain_name : String?
  @[JSON::Field(key: "issuerUri")]
  property issuer_uri : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
