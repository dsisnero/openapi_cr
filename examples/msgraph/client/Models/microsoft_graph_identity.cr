require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIdentity
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.emailIdentity: microsoft.graph.emailIdentity, #microsoft.graph.initiator: microsoft.graph.initiator, #microsoft.graph.provisionedIdentity: microsoft.graph.provisionedIdentity, #microsoft.graph.provisioningServicePrincipal: microsoft.graph.provisioningServicePrincipal, #microsoft.graph.provisioningSystem: microsoft.graph.provisioningSystem, #microsoft.graph.servicePrincipalIdentity: microsoft.graph.servicePrincipalIdentity, #microsoft.graph.sharePointIdentity: microsoft.graph.sharePointIdentity, #microsoft.graph.teamworkApplicationIdentity: microsoft.graph.teamworkApplicationIdentity, #microsoft.graph.teamworkConversationIdentity: microsoft.graph.teamworkConversationIdentity, #microsoft.graph.teamworkTagIdentity: microsoft.graph.teamworkTagIdentity, #microsoft.graph.teamworkUserIdentity: microsoft.graph.teamworkUserIdentity, #microsoft.graph.userIdentity: microsoft.graph.userIdentity}

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
