require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphFederatedIdentityCredential < Entity
  include Serde::Auto

  property audiences : Array(String)?
  property description : String?
  property issuer : String?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property subject : String?
end
