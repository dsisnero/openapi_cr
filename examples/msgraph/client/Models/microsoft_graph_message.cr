require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMessage < OutlookItem
  include Serde::Auto

  property attachments : Array(JSON::Any)?
  @[JSON::Field(key: "bccRecipients")]
  property bcc_recipients : Recipient?
  property body : ItemBody?
  @[JSON::Field(key: "bodyPreview")]
  property body_preview : String?
  @[JSON::Field(key: "ccRecipients")]
  property cc_recipients : Recipient?
  @[JSON::Field(key: "conversationId")]
  property conversation_id : String?
  @[JSON::Field(key: "conversationIndex")]
  property conversation_index : Bytes?
  property extensions : Array(JSON::Any)?
  property flag : FollowupFlag?
  property from : Recipient?
  @[JSON::Field(key: "hasAttachments")]
  property has_attachments : Bool?
  property importance : Importance?
  @[JSON::Field(key: "inferenceClassification")]
  property inference_classification : InferenceClassificationType?
  @[JSON::Field(key: "internetMessageHeaders")]
  property internet_message_headers : InternetMessageHeader?
  @[JSON::Field(key: "internetMessageId")]
  property internet_message_id : String?
  @[JSON::Field(key: "isDeliveryReceiptRequested")]
  property is_delivery_receipt_requested : Bool?
  @[JSON::Field(key: "isDraft")]
  property is_draft : Bool?
  @[JSON::Field(key: "isRead")]
  property is_read : Bool?
  @[JSON::Field(key: "isReadReceiptRequested")]
  property is_read_receipt_requested : Bool?
  @[JSON::Field(key: "multiValueExtendedProperties")]
  property multi_value_extended_properties : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "parentFolderId")]
  property parent_folder_id : String?
  @[JSON::Field(key: "receivedDateTime")]
  property received_date_time : String?
  @[JSON::Field(key: "replyTo")]
  property reply_to : Recipient?
  property sender : Recipient?
  @[JSON::Field(key: "sentDateTime")]
  property sent_date_time : String?
  @[JSON::Field(key: "singleValueExtendedProperties")]
  property single_value_extended_properties : Array(JSON::Any)?
  property subject : String?
  @[JSON::Field(key: "toRecipients")]
  property to_recipients : Recipient?
  @[JSON::Field(key: "uniqueBody")]
  property unique_body : ItemBody?
  @[JSON::Field(key: "webLink")]
  property web_link : String?
end
