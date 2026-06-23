require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSignInLocation
  include Serde::Auto

  property city : String?
  @[JSON::Field(key: "countryOrRegion")]
  property country_or_region : String?
  @[JSON::Field(key: "geoCoordinates")]
  property geo_coordinates : GeoCoordinates?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property state : String?
end
