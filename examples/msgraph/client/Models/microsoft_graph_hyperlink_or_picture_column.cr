require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphHyperlinkOrPictureColumn
  include Serde::Auto

  @[JSON::Field(key: "isPicture")]
  property is_picture : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
