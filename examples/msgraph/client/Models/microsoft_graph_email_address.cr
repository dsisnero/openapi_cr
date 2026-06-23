require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEmailAddress
  include Serde::Auto

  property address : String?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
