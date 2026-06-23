require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphVerifiedDomain
  include Serde::Auto

  property capabilities : String?
  @[JSON::Field(key: "isDefault")]
  property is_default : Bool?
  @[JSON::Field(key: "isInitial")]
  property is_initial : Bool?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property type : String?
end
