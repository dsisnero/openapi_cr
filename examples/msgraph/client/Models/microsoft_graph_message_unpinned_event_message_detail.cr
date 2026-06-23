require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMessageUnpinnedEventMessageDetail < EventMessageDetail
  include Serde::Auto

  @[JSON::Field(key: "eventDateTime")]
  property event_date_time : String?
  property initiator : IdentitySet?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
