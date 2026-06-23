require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEventMessageResponse < EventMessage
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "proposedNewTime")]
  property proposed_new_time : TimeSlot?
  @[JSON::Field(key: "responseType")]
  property response_type : ResponseType?
end
