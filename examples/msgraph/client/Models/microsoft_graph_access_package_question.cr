require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessPackageQuestion < Entity
  include Serde::Auto

  @[JSON::Field(key: "isAnswerEditable")]
  property is_answer_editable : Bool?
  @[JSON::Field(key: "isRequired")]
  property is_required : Bool?
  property localizations : AccessPackageLocalizedText?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property sequence : Int32?
  property text : String?
end
