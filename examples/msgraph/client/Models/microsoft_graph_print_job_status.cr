require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrintJobStatus
  include Serde::Auto

  property description : String?
  property details : Array(JSON::Any)?
  @[JSON::Field(key: "isAcquiredByPrinter")]
  property is_acquired_by_printer : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property state : PrintJobProcessingState?
end
