require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityAnalyzedMessageEvidence < AlertEvidence
  include Serde::Auto

  @[JSON::Field(key: "antiSpamDirection")]
  property anti_spam_direction : String?
  @[JSON::Field(key: "attachmentsCount")]
  property attachments_count : Int32?
  @[JSON::Field(key: "deliveryAction")]
  property delivery_action : String?
  @[JSON::Field(key: "deliveryLocation")]
  property delivery_location : String?
  @[JSON::Field(key: "internetMessageId")]
  property internet_message_id : String?
  property language : String?
  @[JSON::Field(key: "networkMessageId")]
  property network_message_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "p1Sender")]
  property p1_sender : EmailSender?
  @[JSON::Field(key: "p2Sender")]
  property p2_sender : EmailSender?
  @[JSON::Field(key: "receivedDateTime")]
  property received_date_time : String?
  @[JSON::Field(key: "recipientEmailAddress")]
  property recipient_email_address : String?
  @[JSON::Field(key: "senderIp")]
  property sender_ip : String?
  property subject : String?
  @[JSON::Field(key: "threatDetectionMethods")]
  property threat_detection_methods : Array(String)?
  property threats : Array(String)?
  @[JSON::Field(key: "urlCount")]
  property url_count : Int32?
  property urls : Array(String)?
  property urn : String?
end
