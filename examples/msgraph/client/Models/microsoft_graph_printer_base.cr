require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrinterBase < Entity
  include Serde::Auto

  property capabilities : PrinterCapabilities?
  property defaults : PrinterDefaults?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "isAcceptingJobs")]
  property is_accepting_jobs : Bool?
  property jobs : Array(JSON::Any)?
  property location : PrinterLocation?
  property manufacturer : String?
  property model : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property status : PrinterStatus?
end
