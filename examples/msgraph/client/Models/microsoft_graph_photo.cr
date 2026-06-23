require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphPhoto
  include Serde::Auto

  @[JSON::Field(key: "cameraMake")]
  property camera_make : String?
  @[JSON::Field(key: "cameraModel")]
  property camera_model : String?
  @[JSON::Field(key: "exposureDenominator")]
  property exposure_denominator : ReferenceNumeric?
  @[JSON::Field(key: "exposureNumerator")]
  property exposure_numerator : ReferenceNumeric?
  @[JSON::Field(key: "fNumber")]
  property f_number : ReferenceNumeric?
  @[JSON::Field(key: "focalLength")]
  property focal_length : ReferenceNumeric?
  property iso : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property orientation : Int32?
  @[JSON::Field(key: "takenDateTime")]
  property taken_date_time : String?
end
