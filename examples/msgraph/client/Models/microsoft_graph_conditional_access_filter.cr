require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConditionalAccessFilter
  include Serde::Auto

  property mode : FilterMode?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property rule : String?
end
