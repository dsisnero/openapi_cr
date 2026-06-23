require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrintSettings
  include Serde::Auto

  @[JSON::Field(key: "documentConversionEnabled")]
  property document_conversion_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
