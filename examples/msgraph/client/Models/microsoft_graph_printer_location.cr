require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphPrinterLocation
  include Serde::Auto

  @[JSON::Field(key: "altitudeInMeters")]
  property altitude_in_meters : Int32?
  property building : String?
  property city : String?
  @[JSON::Field(key: "countryOrRegion")]
  property country_or_region : String?
  property floor : String?
  @[JSON::Field(key: "floorDescription")]
  property floor_description : String?
  property latitude : ReferenceNumeric?
  property longitude : ReferenceNumeric?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property organization : Array(String)?
  @[JSON::Field(key: "postalCode")]
  property postal_code : String?
  @[JSON::Field(key: "roomDescription")]
  property room_description : String?
  @[JSON::Field(key: "roomName")]
  property room_name : String?
  property site : String?
  @[JSON::Field(key: "stateOrProvince")]
  property state_or_province : String?
  @[JSON::Field(key: "streetAddress")]
  property street_address : String?
  property subdivision : Array(String)?
  property subunit : Array(String)?
end
