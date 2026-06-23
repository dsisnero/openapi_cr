require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphLocationConstraint
  include Serde::Auto

  @[JSON::Field(key: "isRequired")]
  property is_required : Bool?
  property locations : LocationConstraintItem?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "suggestLocation")]
  property suggest_location : Bool?
end
