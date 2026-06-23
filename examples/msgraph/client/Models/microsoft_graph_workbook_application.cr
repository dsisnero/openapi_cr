require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookApplication < Entity
  include Serde::Auto

  @[JSON::Field(key: "calculationMode")]
  property calculation_mode : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
