require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPhysicalOfficeAddress
  include Serde::Auto

  property city : String?
  @[JSON::Field(key: "countryOrRegion")]
  property country_or_region : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "officeLocation")]
  property office_location : String?
  @[JSON::Field(key: "postalCode")]
  property postal_code : String?
  property state : String?
  property street : String?
end
