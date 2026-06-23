require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOptionalClaim
  include Serde::Auto

  @[JSON::Field(key: "additionalProperties")]
  property additional_properties : Array(String)?
  property essential : Bool?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property source : String?
end
