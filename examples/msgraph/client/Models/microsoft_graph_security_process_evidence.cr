require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityProcessEvidence < AlertEvidence
  include Serde::Auto

  @[JSON::Field(key: "detectionStatus")]
  property detection_status : DetectionStatus?
  @[JSON::Field(key: "imageFile")]
  property image_file : FileDetails?
  @[JSON::Field(key: "mdeDeviceId")]
  property mde_device_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "parentProcessCreationDateTime")]
  property parent_process_creation_date_time : String?
  @[JSON::Field(key: "parentProcessId")]
  property parent_process_id : Int32?
  @[JSON::Field(key: "parentProcessImageFile")]
  property parent_process_image_file : FileDetails?
  @[JSON::Field(key: "processCommandLine")]
  property process_command_line : String?
  @[JSON::Field(key: "processCreationDateTime")]
  property process_creation_date_time : String?
  @[JSON::Field(key: "processId")]
  property process_id : Int32?
  @[JSON::Field(key: "userAccount")]
  property user_account : UserAccount?
end
