require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChatViewpoint
  include Serde::Auto

  @[JSON::Field(key: "isHidden")]
  property is_hidden : Bool?
  @[JSON::Field(key: "lastMessageReadDateTime")]
  property last_message_read_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
