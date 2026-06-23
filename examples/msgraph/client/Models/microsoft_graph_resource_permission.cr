require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphResourcePermission
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property type : String?
  property value : String?
end
