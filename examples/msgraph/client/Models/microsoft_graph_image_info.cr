require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphImageInfo
  include Serde::Auto

  @[JSON::Field(key: "addImageQuery")]
  property add_image_query : Bool?
  @[JSON::Field(key: "alternateText")]
  property alternate_text : String?
  @[JSON::Field(key: "alternativeText")]
  property alternative_text : String?
  @[JSON::Field(key: "iconUrl")]
  property icon_url : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
