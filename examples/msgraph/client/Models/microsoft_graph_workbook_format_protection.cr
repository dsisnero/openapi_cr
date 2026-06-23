require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookFormatProtection < Entity
  include Serde::Auto

  @[JSON::Field(key: "formulaHidden")]
  property formula_hidden : Bool?
  property locked : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
