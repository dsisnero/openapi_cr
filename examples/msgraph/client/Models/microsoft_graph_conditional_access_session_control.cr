require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConditionalAccessSessionControl
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.applicationEnforcedRestrictionsSessionControl: microsoft.graph.applicationEnforcedRestrictionsSessionControl, #microsoft.graph.cloudAppSecuritySessionControl: microsoft.graph.cloudAppSecuritySessionControl, #microsoft.graph.persistentBrowserSessionControl: microsoft.graph.persistentBrowserSessionControl, #microsoft.graph.signInFrequencySessionControl: microsoft.graph.signInFrequencySessionControl}

  @[JSON::Field(key: "isEnabled")]
  property is_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
