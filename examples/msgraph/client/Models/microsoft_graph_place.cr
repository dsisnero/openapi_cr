require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPlace < Entity
  include Serde::Auto

  property address : PhysicalAddress?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "geoCoordinates")]
  property geo_coordinates : OutlookGeoCoordinates?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property phone : String?
end
