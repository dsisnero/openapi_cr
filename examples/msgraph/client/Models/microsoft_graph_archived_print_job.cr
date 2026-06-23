require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphArchivedPrintJob
  include Serde::Auto

  @[JSON::Field(key: "acquiredByPrinter")]
  property acquired_by_printer : Bool?
  @[JSON::Field(key: "acquiredDateTime")]
  property acquired_date_time : String?
  @[JSON::Field(key: "completionDateTime")]
  property completion_date_time : String?
  @[JSON::Field(key: "copiesPrinted")]
  property copies_printed : Int32?
  @[JSON::Field(key: "createdBy")]
  property created_by : UserIdentity?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "printerId")]
  property printer_id : String?
  @[JSON::Field(key: "processingState")]
  property processing_state : PrintJobProcessingState?
end
