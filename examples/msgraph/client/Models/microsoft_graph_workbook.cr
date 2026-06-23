require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbook < Entity
  include Serde::Auto

  property application : WorkbookApplication?
  property comments : Array(JSON::Any)?
  property functions : WorkbookFunctions?
  property names : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property operations : Array(JSON::Any)?
  property tables : Array(JSON::Any)?
  property worksheets : Array(JSON::Any)?
end
