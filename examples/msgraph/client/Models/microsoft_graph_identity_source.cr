require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIdentitySource
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.azureActiveDirectoryTenant: microsoft.graph.azureActiveDirectoryTenant, #microsoft.graph.crossCloudAzureActiveDirectoryTenant: microsoft.graph.crossCloudAzureActiveDirectoryTenant, #microsoft.graph.domainIdentitySource: microsoft.graph.domainIdentitySource, #microsoft.graph.externalDomainFederation: microsoft.graph.externalDomainFederation}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
