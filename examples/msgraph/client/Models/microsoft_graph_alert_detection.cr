require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAlertDetection
  include Serde::Auto

  @[JSON::Field(key: "detectionType")]
  property detection_type : String?
  property method : String?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
