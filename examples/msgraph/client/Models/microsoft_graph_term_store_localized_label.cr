require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTermStoreLocalizedLabel
  include Serde::Auto

  @[JSON::Field(key: "isDefault")]
  property is_default : Bool?
  @[JSON::Field(key: "languageTag")]
  property language_tag : String?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
