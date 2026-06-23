require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSubjectSet
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.attributeRuleMembers: microsoft.graph.attributeRuleMembers, #microsoft.graph.connectedOrganizationMembers: microsoft.graph.connectedOrganizationMembers, #microsoft.graph.externalSponsors: microsoft.graph.externalSponsors, #microsoft.graph.groupMembers: microsoft.graph.groupMembers, #microsoft.graph.internalSponsors: microsoft.graph.internalSponsors, #microsoft.graph.requestorManager: microsoft.graph.requestorManager, #microsoft.graph.singleServicePrincipal: microsoft.graph.singleServicePrincipal, #microsoft.graph.singleUser: microsoft.graph.singleUser, #microsoft.graph.targetApplicationOwners: microsoft.graph.targetApplicationOwners, #microsoft.graph.targetManager: microsoft.graph.targetManager}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
