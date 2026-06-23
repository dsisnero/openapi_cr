require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMembersAddedEventMessageDetail < EventMessageDetail
  include Serde::Auto

  property initiator : IdentitySet?
  property members : TeamworkUserIdentity?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "visibleHistoryStartDateTime")]
  property visible_history_start_date_time : String?
end
