require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphContentTypeInfo
  include Serde::Auto

  property id : String?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
