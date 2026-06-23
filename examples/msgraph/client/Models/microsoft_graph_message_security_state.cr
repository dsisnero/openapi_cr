require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMessageSecurityState
  include Serde::Auto

  @[JSON::Field(key: "connectingIP")]
  property connecting_ip : String?
  @[JSON::Field(key: "deliveryAction")]
  property delivery_action : String?
  @[JSON::Field(key: "deliveryLocation")]
  property delivery_location : String?
  property directionality : String?
  @[JSON::Field(key: "internetMessageId")]
  property internet_message_id : String?
  @[JSON::Field(key: "messageFingerprint")]
  property message_fingerprint : String?
  @[JSON::Field(key: "messageReceivedDateTime")]
  property message_received_date_time : String?
  @[JSON::Field(key: "messageSubject")]
  property message_subject : String?
  @[JSON::Field(key: "networkMessageId")]
  property network_message_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
