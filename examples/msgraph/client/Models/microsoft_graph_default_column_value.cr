require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDefaultColumnValue
  include Serde::Auto

  property formula : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property value : String?
end
