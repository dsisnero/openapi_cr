require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphVisualInfo
  include Serde::Auto

  property attribution : ImageInfo?
  @[JSON::Field(key: "backgroundColor")]
  property background_color : String?
  property content : Json?
  property description : String?
  @[JSON::Field(key: "displayText")]
  property display_text : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
