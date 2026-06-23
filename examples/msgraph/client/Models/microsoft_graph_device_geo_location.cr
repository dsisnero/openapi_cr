require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphDeviceGeoLocation
  include Serde::Auto

  property altitude : ReferenceNumeric?
  property heading : ReferenceNumeric?
  @[JSON::Field(key: "horizontalAccuracy")]
  property horizontal_accuracy : ReferenceNumeric?
  @[JSON::Field(key: "lastCollectedDateTime")]
  property last_collected_date_time : String?
  property latitude : ReferenceNumeric?
  property longitude : ReferenceNumeric?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property speed : ReferenceNumeric?
  @[JSON::Field(key: "verticalAccuracy")]
  property vertical_accuracy : ReferenceNumeric?
end
