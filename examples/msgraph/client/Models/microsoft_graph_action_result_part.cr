require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphActionResultPart
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.aadUserConversationMemberResult: microsoft.graph.aadUserConversationMemberResult}

  property error : PublicError?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
