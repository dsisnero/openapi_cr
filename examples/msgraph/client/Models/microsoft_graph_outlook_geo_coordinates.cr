require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphOutlookGeoCoordinates
  include Serde::Auto

  property accuracy : ReferenceNumeric?
  property altitude : ReferenceNumeric?
  @[JSON::Field(key: "altitudeAccuracy")]
  property altitude_accuracy : ReferenceNumeric?
  property latitude : ReferenceNumeric?
  property longitude : ReferenceNumeric?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
