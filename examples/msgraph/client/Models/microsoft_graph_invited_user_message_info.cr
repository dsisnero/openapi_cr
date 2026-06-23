require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphInvitedUserMessageInfo
  include Serde::Auto

  @[JSON::Field(key: "ccRecipients")]
  property cc_recipients : Recipient?
  @[JSON::Field(key: "customizedMessageBody")]
  property customized_message_body : String?
  @[JSON::Field(key: "messageLanguage")]
  property message_language : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
