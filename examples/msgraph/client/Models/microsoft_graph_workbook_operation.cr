require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookOperation < Entity
  include Serde::Auto

  property error : WorkbookOperationError?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "resourceLocation")]
  property resource_location : String?
  property status : WorkbookOperationStatus?
end
