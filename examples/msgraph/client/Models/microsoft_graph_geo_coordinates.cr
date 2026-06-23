require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphGeoCoordinates
  include Serde::Auto

  property altitude : ReferenceNumeric?
  property latitude : ReferenceNumeric?
  property longitude : ReferenceNumeric?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
