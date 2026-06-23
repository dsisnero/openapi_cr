require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMailTips
  include Serde::Auto

  @[JSON::Field(key: "automaticReplies")]
  property automatic_replies : AutomaticRepliesMailTips?
  @[JSON::Field(key: "customMailTip")]
  property custom_mail_tip : String?
  @[JSON::Field(key: "deliveryRestricted")]
  property delivery_restricted : Bool?
  @[JSON::Field(key: "emailAddress")]
  property email_address : EmailAddress?
  property error : MailTipsError?
  @[JSON::Field(key: "externalMemberCount")]
  property external_member_count : Int32?
  @[JSON::Field(key: "isModerated")]
  property is_moderated : Bool?
  @[JSON::Field(key: "mailboxFull")]
  property mailbox_full : Bool?
  @[JSON::Field(key: "maxMessageSize")]
  property max_message_size : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "recipientScope")]
  property recipient_scope : RecipientScopeType?
  @[JSON::Field(key: "recipientSuggestions")]
  property recipient_suggestions : Recipient?
  @[JSON::Field(key: "totalMemberCount")]
  property total_member_count : Int32?
end
