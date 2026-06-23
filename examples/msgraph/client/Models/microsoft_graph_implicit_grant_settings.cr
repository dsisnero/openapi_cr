require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphImplicitGrantSettings
  include Serde::Auto

  @[JSON::Field(key: "enableAccessTokenIssuance")]
  property enable_access_token_issuance : Bool?
  @[JSON::Field(key: "enableIdTokenIssuance")]
  property enable_id_token_issuance : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
