require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphControlScore
  include Serde::Auto

  @[JSON::Field(key: "controlCategory")]
  property control_category : String?
  @[JSON::Field(key: "controlName")]
  property control_name : String?
  property description : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property score : ReferenceNumeric?
end
