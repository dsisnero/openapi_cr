require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessPackageMultipleChoiceQuestion < AccessPackageQuestion
  include Serde::Auto

  property choices : AccessPackageAnswerChoice?
  @[JSON::Field(key: "isMultipleSelectionAllowed")]
  property is_multiple_selection_allowed : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
