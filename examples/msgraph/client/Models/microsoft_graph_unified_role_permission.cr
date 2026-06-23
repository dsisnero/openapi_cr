require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUnifiedRolePermission
  include Serde::Auto

  @[JSON::Field(key: "allowedResourceActions")]
  property allowed_resource_actions : Array(String)?
  property condition : String?
  @[JSON::Field(key: "excludedResourceActions")]
  property excluded_resource_actions : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
