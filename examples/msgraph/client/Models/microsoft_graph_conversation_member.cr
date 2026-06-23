require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConversationMember < Entity
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property roles : Array(String)?
  @[JSON::Field(key: "visibleHistoryStartDateTime")]
  property visible_history_start_date_time : String?
end
