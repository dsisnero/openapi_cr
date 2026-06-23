require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCallRecordsEndpoint
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.callRecords.participantEndpoint: microsoft.graph.callRecords.participantEndpoint, #microsoft.graph.callRecords.serviceEndpoint: microsoft.graph.callRecords.serviceEndpoint}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "userAgent")]
  property user_agent : UserAgent?
end
