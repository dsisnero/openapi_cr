require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConditionalAccessLocations
  include Serde::Auto

  @[JSON::Field(key: "excludeLocations")]
  property exclude_locations : Array(String)?
  @[JSON::Field(key: "includeLocations")]
  property include_locations : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
