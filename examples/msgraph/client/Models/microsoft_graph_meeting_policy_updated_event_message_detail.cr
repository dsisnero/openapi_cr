require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMeetingPolicyUpdatedEventMessageDetail < EventMessageDetail
  include Serde::Auto

  property initiator : IdentitySet?
  @[JSON::Field(key: "meetingChatEnabled")]
  property meeting_chat_enabled : Bool?
  @[JSON::Field(key: "meetingChatId")]
  property meeting_chat_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
