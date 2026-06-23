require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphThumbnail
  include Serde::Auto

  property content : Bytes?
  property height : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "sourceItemId")]
  property source_item_id : String?
  property url : String?
  property width : Int32?
end
