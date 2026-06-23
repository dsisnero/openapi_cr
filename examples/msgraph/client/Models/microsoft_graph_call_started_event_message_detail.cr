require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCallStartedEventMessageDetail < EventMessageDetail
  include Serde::Auto

  @[JSON::Field(key: "callEventType")]
  property call_event_type : TeamworkCallEventType?
  @[JSON::Field(key: "callId")]
  property call_id : String?
  property initiator : IdentitySet?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
