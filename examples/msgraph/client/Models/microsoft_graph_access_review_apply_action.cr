require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessReviewApplyAction
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.disableAndDeleteUserApplyAction: microsoft.graph.disableAndDeleteUserApplyAction, #microsoft.graph.removeAccessApplyAction: microsoft.graph.removeAccessApplyAction}

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
