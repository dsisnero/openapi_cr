require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConditionalAccessRoot < Entity
  include Serde::Auto

  @[JSON::Field(key: "authenticationContextClassReferences")]
  property authentication_context_class_references : Array(JSON::Any)?
  @[JSON::Field(key: "namedLocations")]
  property named_locations : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property policies : Array(JSON::Any)?
  property templates : Array(JSON::Any)?
end
