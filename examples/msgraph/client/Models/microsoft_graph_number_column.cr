require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphNumberColumn
  include Serde::Auto

  @[JSON::Field(key: "decimalPlaces")]
  property decimal_places : String?
  @[JSON::Field(key: "displayAs")]
  property display_as : String?
  property maximum : ReferenceNumeric?
  property minimum : ReferenceNumeric?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
