require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrintOperationStatus
  include Serde::Auto

  property description : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property state : PrintOperationProcessingState?
end
