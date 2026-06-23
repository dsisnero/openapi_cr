require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphApplePushNotificationCertificate < Entity
  include Serde::Auto

  @[JSON::Field(key: "appleIdentifier")]
  property apple_identifier : String?
  property certificate : String?
  @[JSON::Field(key: "certificateSerialNumber")]
  property certificate_serial_number : String?
  @[JSON::Field(key: "certificateUploadFailureReason")]
  property certificate_upload_failure_reason : String?
  @[JSON::Field(key: "certificateUploadStatus")]
  property certificate_upload_status : String?
  @[JSON::Field(key: "expirationDateTime")]
  property expiration_date_time : String?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "topicIdentifier")]
  property topic_identifier : String?
end
