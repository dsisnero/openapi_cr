require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessPackageAnswer
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.accessPackageAnswerString: microsoft.graph.accessPackageAnswerString}

  @[JSON::Field(key: "answeredQuestion")]
  property answered_question : AccessPackageQuestion?
  @[JSON::Field(key: "displayValue")]
  property display_value : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
