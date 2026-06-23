require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphInsightIdentity
  include Serde::Auto

  property address : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
