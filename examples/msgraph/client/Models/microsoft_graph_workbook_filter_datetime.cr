require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookFilterDatetime
  include Serde::Auto

  property date : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property specificity : String?
end
