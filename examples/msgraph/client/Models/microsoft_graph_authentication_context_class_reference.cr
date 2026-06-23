require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAuthenticationContextClassReference < Entity
  include Serde::Auto

  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "isAvailable")]
  property is_available : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
