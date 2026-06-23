require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConditionalAccessUsers
  include Serde::Auto

  @[JSON::Field(key: "excludeGroups")]
  property exclude_groups : Array(String)?
  @[JSON::Field(key: "excludeRoles")]
  property exclude_roles : Array(String)?
  @[JSON::Field(key: "excludeUsers")]
  property exclude_users : Array(String)?
  @[JSON::Field(key: "includeGroups")]
  property include_groups : Array(String)?
  @[JSON::Field(key: "includeRoles")]
  property include_roles : Array(String)?
  @[JSON::Field(key: "includeUsers")]
  property include_users : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
