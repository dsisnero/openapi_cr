require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphKeyValue
  include Serde::Auto

  property key : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property value : String?
end
