require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCountryNamedLocation < NamedLocation
  include Serde::Auto

  @[JSON::Field(key: "countriesAndRegions")]
  property countries_and_regions : Array(String)?
  @[JSON::Field(key: "countryLookupMethod")]
  property country_lookup_method : CountryLookupMethodType?
  @[JSON::Field(key: "includeUnknownCountriesAndRegions")]
  property include_unknown_countries_and_regions : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
