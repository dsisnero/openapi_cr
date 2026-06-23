require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookNamedItem < Entity
  include Serde::Auto

  property comment : String?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property scope : String?
  property type : String?
  property value : Json?
  property visible : Bool?
  property worksheet : WorkbookWorksheet?
end
