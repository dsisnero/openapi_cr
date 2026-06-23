require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIdentitySet
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.chatMessageFromIdentitySet: microsoft.graph.chatMessageFromIdentitySet, #microsoft.graph.chatMessageMentionedIdentitySet: microsoft.graph.chatMessageMentionedIdentitySet, #microsoft.graph.chatMessageReactionIdentitySet: microsoft.graph.chatMessageReactionIdentitySet, #microsoft.graph.sharePointIdentitySet: microsoft.graph.sharePointIdentitySet}

  property application : Identity?
  property device : Identity?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property user : Identity?
end
