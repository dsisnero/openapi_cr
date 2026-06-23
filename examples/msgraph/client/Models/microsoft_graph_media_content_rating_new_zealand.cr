require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMediaContentRatingNewZealand
  include Serde::Auto

  @[JSON::Field(key: "movieRating")]
  property movie_rating : RatingNewZealandMoviesType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "tvRating")]
  property tv_rating : RatingNewZealandTelevisionType?
end
