require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMessageRulePredicates
  include Serde::Auto

  @[JSON::Field(key: "bodyContains")]
  property body_contains : Array(String)?
  @[JSON::Field(key: "bodyOrSubjectContains")]
  property body_or_subject_contains : Array(String)?
  property categories : Array(String)?
  @[JSON::Field(key: "fromAddresses")]
  property from_addresses : Recipient?
  @[JSON::Field(key: "hasAttachments")]
  property has_attachments : Bool?
  @[JSON::Field(key: "headerContains")]
  property header_contains : Array(String)?
  property importance : Importance?
  @[JSON::Field(key: "isApprovalRequest")]
  property is_approval_request : Bool?
  @[JSON::Field(key: "isAutomaticForward")]
  property is_automatic_forward : Bool?
  @[JSON::Field(key: "isAutomaticReply")]
  property is_automatic_reply : Bool?
  @[JSON::Field(key: "isEncrypted")]
  property is_encrypted : Bool?
  @[JSON::Field(key: "isMeetingRequest")]
  property is_meeting_request : Bool?
  @[JSON::Field(key: "isMeetingResponse")]
  property is_meeting_response : Bool?
  @[JSON::Field(key: "isNonDeliveryReport")]
  property is_non_delivery_report : Bool?
  @[JSON::Field(key: "isPermissionControlled")]
  property is_permission_controlled : Bool?
  @[JSON::Field(key: "isReadReceipt")]
  property is_read_receipt : Bool?
  @[JSON::Field(key: "isSigned")]
  property is_signed : Bool?
  @[JSON::Field(key: "isVoicemail")]
  property is_voicemail : Bool?
  @[JSON::Field(key: "messageActionFlag")]
  property message_action_flag : MessageActionFlag?
  @[JSON::Field(key: "notSentToMe")]
  property not_sent_to_me : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "recipientContains")]
  property recipient_contains : Array(String)?
  @[JSON::Field(key: "senderContains")]
  property sender_contains : Array(String)?
  property sensitivity : Sensitivity?
  @[JSON::Field(key: "sentCcMe")]
  property sent_cc_me : Bool?
  @[JSON::Field(key: "sentOnlyToMe")]
  property sent_only_to_me : Bool?
  @[JSON::Field(key: "sentToAddresses")]
  property sent_to_addresses : Recipient?
  @[JSON::Field(key: "sentToMe")]
  property sent_to_me : Bool?
  @[JSON::Field(key: "sentToOrCcMe")]
  property sent_to_or_cc_me : Bool?
  @[JSON::Field(key: "subjectContains")]
  property subject_contains : Array(String)?
  @[JSON::Field(key: "withinSizeRange")]
  property within_size_range : SizeRange?
end
