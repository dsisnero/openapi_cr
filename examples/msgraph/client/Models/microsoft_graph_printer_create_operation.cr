require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrinterCreateOperation < PrintOperation
  include Serde::Auto

  property certificate : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property printer : Printer?
end
