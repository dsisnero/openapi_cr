require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAnonymousGuestConversationMember < ConversationMember
  include Serde::Auto

  @[JSON::Field(key: "anonymousGuestId")]
  property anonymous_guest_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
