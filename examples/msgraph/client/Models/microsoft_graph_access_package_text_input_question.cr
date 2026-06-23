require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessPackageTextInputQuestion < AccessPackageQuestion
  include Serde::Auto

  @[JSON::Field(key: "isSingleLineQuestion")]
  property is_single_line_question : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "regexPattern")]
  property regex_pattern : String?
end
