require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOnenote < Entity
  include Serde::Auto

  property notebooks : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property operations : Array(JSON::Any)?
  property pages : Array(JSON::Any)?
  property resources : Array(JSON::Any)?
  @[JSON::Field(key: "sectionGroups")]
  property section_groups : Array(JSON::Any)?
  property sections : Array(JSON::Any)?
end
