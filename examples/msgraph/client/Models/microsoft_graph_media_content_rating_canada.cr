require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMediaContentRatingCanada
  include Serde::Auto

  @[JSON::Field(key: "movieRating")]
  property movie_rating : RatingCanadaMoviesType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "tvRating")]
  property tv_rating : RatingCanadaTelevisionType?
end
