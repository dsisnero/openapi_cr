require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMeetingInfo
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.joinMeetingIdMeetingInfo: microsoft.graph.joinMeetingIdMeetingInfo, #microsoft.graph.organizerMeetingInfo: microsoft.graph.organizerMeetingInfo, #microsoft.graph.tokenMeetingInfo: microsoft.graph.tokenMeetingInfo}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
