require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessPackageAnswerChoice
  include Serde::Auto

  @[JSON::Field(key: "actualValue")]
  property actual_value : String?
  property localizations : AccessPackageLocalizedText?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property text : String?
end
