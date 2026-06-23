require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookWorksheetProtection < Entity
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property options : WorkbookWorksheetProtectionOptions?
  @[JSON::Field(key: "protected")]
  property protected_escaped : Bool?
end
