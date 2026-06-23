require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConditionalAccessPlatforms
  include Serde::Auto

  @[JSON::Field(key: "excludePlatforms")]
  property exclude_platforms : Array(JSON::Any)?
  @[JSON::Field(key: "includePlatforms")]
  property include_platforms : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
