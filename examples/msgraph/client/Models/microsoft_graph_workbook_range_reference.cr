require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookRangeReference
  include Serde::Auto

  property address : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
