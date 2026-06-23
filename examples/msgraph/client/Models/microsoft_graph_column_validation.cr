require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphColumnValidation
  include Serde::Auto

  @[JSON::Field(key: "defaultLanguage")]
  property default_language : String?
  property descriptions : DisplayNameLocalization?
  property formula : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
