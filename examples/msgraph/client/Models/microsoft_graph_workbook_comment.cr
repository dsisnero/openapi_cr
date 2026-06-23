require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookComment < Entity
  include Serde::Auto

  property content : String?
  @[JSON::Field(key: "contentType")]
  property content_type : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property replies : Array(JSON::Any)?
end
