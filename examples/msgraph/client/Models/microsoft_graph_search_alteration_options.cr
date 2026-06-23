require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSearchAlterationOptions
  include Serde::Auto

  @[JSON::Field(key: "enableModification")]
  property enable_modification : Bool?
  @[JSON::Field(key: "enableSuggestion")]
  property enable_suggestion : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
