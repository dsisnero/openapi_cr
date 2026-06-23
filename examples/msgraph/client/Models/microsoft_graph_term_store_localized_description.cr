require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTermStoreLocalizedDescription
  include Serde::Auto

  property description : String?
  @[JSON::Field(key: "languageTag")]
  property language_tag : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
