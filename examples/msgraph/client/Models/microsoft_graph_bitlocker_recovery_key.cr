require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBitlockerRecoveryKey < Entity
  include Serde::Auto

  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "deviceId")]
  property device_id : String?
  property key : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "volumeType")]
  property volume_type : VolumeType?
end
