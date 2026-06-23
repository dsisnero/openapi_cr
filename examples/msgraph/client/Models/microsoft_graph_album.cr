require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAlbum
  include Serde::Auto

  @[JSON::Field(key: "coverImageItemId")]
  property cover_image_item_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
