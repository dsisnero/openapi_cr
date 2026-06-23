require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDisplayNameLocalization
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "languageTag")]
  property language_tag : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
