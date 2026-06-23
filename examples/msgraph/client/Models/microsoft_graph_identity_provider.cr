require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIdentityProvider < Entity
  include Serde::Auto

  @[JSON::Field(key: "clientId")]
  property client_id : String?
  @[JSON::Field(key: "clientSecret")]
  property client_secret : String?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property type : String?
end
