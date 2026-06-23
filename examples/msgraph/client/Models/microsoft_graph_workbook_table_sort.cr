require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookTableSort < Entity
  include Serde::Auto

  property fields : WorkbookSortField?
  @[JSON::Field(key: "matchCase")]
  property match_case : Bool?
  property method : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
