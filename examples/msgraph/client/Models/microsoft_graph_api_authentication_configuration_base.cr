require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphApiAuthenticationConfigurationBase
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.basicAuthentication: microsoft.graph.basicAuthentication, #microsoft.graph.clientCertificateAuthentication: microsoft.graph.clientCertificateAuthentication, #microsoft.graph.pkcs12Certificate: microsoft.graph.pkcs12Certificate}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
