require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityFileEvidence < AlertEvidence
  include Serde::Auto

  @[JSON::Field(key: "detectionStatus")]
  property detection_status : DetectionStatus?
  @[JSON::Field(key: "fileDetails")]
  property file_details : FileDetails?
  @[JSON::Field(key: "mdeDeviceId")]
  property mde_device_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
