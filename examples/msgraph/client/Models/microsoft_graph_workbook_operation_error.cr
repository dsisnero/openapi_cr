require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookOperationError
  include Serde::Auto

  property code : String?
  @[JSON::Field(key: "innerError")]
  property inner_error : WorkbookOperationError?
  property message : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
