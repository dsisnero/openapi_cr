require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamFunSettings
  include Serde::Auto

  @[JSON::Field(key: "allowCustomMemes")]
  property allow_custom_memes : Bool?
  @[JSON::Field(key: "allowGiphy")]
  property allow_giphy : Bool?
  @[JSON::Field(key: "allowStickersAndMemes")]
  property allow_stickers_and_memes : Bool?
  @[JSON::Field(key: "giphyContentRating")]
  property giphy_content_rating : GiphyRatingType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
