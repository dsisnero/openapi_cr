require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTermStoreStore < Entity
  include Serde::Auto

  @[JSON::Field(key: "defaultLanguageTag")]
  property default_language_tag : String?
  property groups : Array(JSON::Any)?
  @[JSON::Field(key: "languageTags")]
  property language_tags : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property sets : Array(JSON::Any)?
end
