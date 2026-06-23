require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCallRecordsUserAgent
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.callRecords.clientUserAgent: microsoft.graph.callRecords.clientUserAgent, #microsoft.graph.callRecords.serviceUserAgent: microsoft.graph.callRecords.serviceUserAgent}

  @[JSON::Field(key: "applicationVersion")]
  property application_version : String?
  @[JSON::Field(key: "headerValue")]
  property header_value : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
