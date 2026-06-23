require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphThumbnailSet < Entity
  include Serde::Auto

  property large : Thumbnail?
  property medium : Thumbnail?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property small : Thumbnail?
  property source : Thumbnail?
end
